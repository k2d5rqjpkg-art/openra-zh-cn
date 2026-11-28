"""把 OpenRA 的 Fluent 文案机械翻译成中文（保留 key / 注释 / 占位符）。

用法：
  python translate_openra.py --scan            # 只统计
  python translate_openra.py --translate       # 调 DeepSeek 翻译并缓存
  python translate_openra.py --apply           # 备份后写回 .ftl

设计要点：
  * 只翻译 `key = value` 和 `    .attr = value` 的值部分，key 与缩进不动；
  * 含 `{ $var }` 占位符的条目，翻译后校验占位符必须完整保留，否则回退英文；
  * 多行值会被合并为单行（Fluent 允许），避免破坏语法；
  * 原始文件先备份到 backup/，随时可还原。
"""
from __future__ import annotations

import argparse
import json
import os
import pathlib
import re
import sys
import time
from concurrent.futures import ThreadPoolExecutor

INSTALL = pathlib.Path(r"C:\Program Files\OpenRA")
MODS = INSTALL / "mods"
WORK = pathlib.Path(r"D:\HARNESS\openra-cn")
CACHE = WORK / "translations.json"
BACKUP = WORK / "backup"
ENV = pathlib.Path(r"D:\hermes\.hermes\.env")

KEY_RE = re.compile(r"^([A-Za-z0-9_.\-]+)\s*=\s?(.*)$")
ATTR_RE = re.compile(r"^(\s+\.[A-Za-z0-9_\-]+)\s*=\s?(.*)$")
INCLUDE_MAPS = os.environ.get("OPENRA_CN_MAPS") == "1"
PLACEHOLDER = re.compile(r"\{\s*\$[A-Za-z0-9_\-.]+[^}]*\}")

GLOSSARY = """
建造场=Construction Yard；基地车=MCV；电力=Power；资金=Credits；矿石=Ore；精炼厂=Refinery；
矿石储存罐=Silo；兵营=Barracks；战车工厂=War Factory；雷达站=Radar Dome；直升机坪=Helipad；
维修中心=Repair Facility；炮塔=Turret；电磁塔=Tesla Coil；碉堡=Pillbox；沙袋=Sandbag；
步兵=Infantry；步枪兵=Rifle Infantry；火箭兵=Rocket Soldier；工程师=Engineer；手榴弹兵=Grenadier；
喷火兵=Flamethrower；火炮=Artillery；轻型坦克=Light Tank；中型坦克=Medium Tank；重型坦克=Heavy Tank；
猛犸坦克=Mammoth Tank；采矿车=Harvester；运输直升机=Chinook；长弓直升机=Longbow；
空袭=Airstrike；核弹=Nuclear Missile；时空传送仪=Chronosphere；铁幕=Iron Curtain；
间谍=Spy；窃贼=Thief；谭雅=Tanya；任务=Mission；战役=Campaign；遭遇战=Skirmish；
多人游戏=Multiplayer；房间=Lobby；主机=Host；地图=Map；战争迷雾=Fog of War；
姿态=Stance；星级=Veterancy；快捷键=Hotkey；设置=Settings；音频=Audio；图形=Graphics
""".strip()


def scan() -> dict:
    """返回 {原文: [出现次数]}，并统计复杂条目。"""
    out: dict[str, int] = {}
    complex_skip: list[str] = []
    for f in sorted(MODS.rglob("*.ftl")):
        if "\\maps\\" in str(f) and not INCLUDE_MAPS:
            continue
        lines = f.read_text(encoding="utf-8").splitlines()
        i = 0
        while i < len(lines):
            m = ATTR_RE.match(lines[i]) or KEY_RE.match(lines[i])
            if not m:
                i += 1
                continue
            parts = [m.group(2).strip()] if m.group(2).strip() else []
            j = i + 1
            while j < len(lines):
                nxt = lines[j]
                if not nxt.strip():
                    k = j + 1
                    while k < len(lines) and not lines[k].strip():
                        k += 1
                    if k < len(lines) and (lines[k].startswith(("    ", "\t")) or lines[k].lstrip().startswith(".")):
                        j = k
                        continue
                    break
                if KEY_RE.match(nxt) or ATTR_RE.match(nxt) or nxt.lstrip().startswith("#"):
                    break
                if nxt.startswith(("    ", "\t")):
                    parts.append(nxt.strip())
                    j += 1
                else:
                    break
            text = " ".join(parts).strip()
            if text:
                if text.startswith("{") or "->" in text:
                    complex_skip.append(text[:60])
                else:
                    out[text] = out.get(text, 0) + 1
            i = j if j > i else i + 1
    return {"texts": out, "complex": complex_skip}


def api_key() -> str:
    for line in ENV.read_text(encoding="utf-8", errors="replace").splitlines():
        if line.startswith("DEEPSEEK_API_KEY="):
            return line.split("=", 1)[1].strip().strip('"').strip("'")
    raise SystemExit("找不到 DEEPSEEK_API_KEY")


def call_deepseek(key: str, batch: list[str]) -> dict[str, str]:
    import urllib.request

    payload = {
        "model": "deepseek-flash",
        "temperature": 0.2,
        "response_format": {"type": "json_object"},
        "messages": [
            {"role": "system", "content":
             "你是《命令与征服》红警系列的老玩家兼本地化译者，把英文游戏文案翻成简体中文。\n"
             "规则：\n"
             "1) 只输出 JSON：{\"t\": [\"译文1\", \"译文2\", ...]}，长度与输入数组完全一致、顺序一致；\n"
             "2) 保留所有 { $变量 } 占位符原样，不要翻译、不要改名；\n"
             "3) 保留 [ ] 包裹的标记、% 与数字、单位符号原样；\n"
             "4) UI 用语简短、用游戏习惯译法（栏位名 2-6 字）；\n"
             "5) 术语按下表统一：" + GLOSSARY + "\n"
             "6) 已经是专有名词（如 Tanya、Nod、GDI）可音译或保留；不要加解释、不要加标点之外的说明。"},
            {"role": "user", "content": json.dumps({"s": batch}, ensure_ascii=False)},
        ],
    }
    req = urllib.request.Request(
        "https://api.deepseek.com/chat/completions",
        data=json.dumps(payload).encode("utf-8"),
        headers={"Content-Type": "application/json", "Authorization": f"Bearer {key}"},
        method="POST",
    )
    with urllib.request.urlopen(req, timeout=120) as r:
        body = json.loads(r.read().decode("utf-8"))
    content = body["choices"][0]["message"]["content"]
    data = json.loads(content)
    arr = data.get("t") or data.get("translations") or []
    if len(arr) != len(batch):
        raise ValueError(f"长度不符 {len(arr)} != {len(batch)}")
    return dict(zip(batch, arr))


def translate(texts: list[str], workers: int = 6) -> dict[str, str]:
    key = api_key()
    cache: dict[str, str] = json.loads(CACHE.read_text(encoding="utf-8")) if CACHE.exists() else {}
    todo = [t for t in texts if t not in cache]

    # 按字符数分批，单批约 1800 字符
    batches: list[list[str]] = []
    cur: list[str] = []
    size = 0
    for t in todo:
        if size + len(t) > 1800 and cur:
            batches.append(cur)
            cur, size = [], 0
        cur.append(t)
        size += len(t) + 1
    if cur:
        batches.append(cur)

    print(f"待译 {len(todo)} 条，分 {len(batches)} 批，并发 {workers}", flush=True)
    done = 0
    lock_fail = []

    def work(batch: list[str]):
        nonlocal done
        for attempt in range(3):
            try:
                got = call_deepseek(key, batch)
                # 校验占位符
                fixed = {}
                for src, dst in got.items():
                    need = PLACEHOLDER.findall(src)
                    if all(p in dst for p in need):
                        fixed[src] = dst
                    else:
                        lock_fail.append(src[:60])
                        fixed[src] = src          # 回退英文
                with open(CACHE, "w", encoding="utf-8") as fh:
                    json.dump({**cache, **fixed}, fh, ensure_ascii=False, indent=1)
                cache.update(fixed)
                done += len(batch)
                print(f"  [{done}/{len(todo)}]", flush=True)
                return
            except Exception as e:
                print(f"  重试 {attempt+1}: {type(e).__name__} {str(e)[:80]}", flush=True)
                time.sleep(2 + attempt * 3)
        print("  放弃一批", flush=True)

    with ThreadPoolExecutor(max_workers=workers) as pool:
        list(pool.map(work, batches))
    CACHE.write_text(json.dumps(cache, ensure_ascii=False, indent=1), encoding="utf-8")
    print("完成，缓存条目:", len(cache), " 占位符回退:", len(lock_fail))
    return cache


def apply(cache: dict[str, str]) -> None:
    """把译文写回 .ftl。

    关键点：一个条目的值可能跨多行、且中间夹空行（Fluent 允许多行值）。
    旧实现只吃到第一个空行就停，导致「译文一行 + 残留英文几行」，把文件搞坏。
    这里改成：一直吃到下一个顶层 key / 注释为止，整段合并成单行后再写。
    """
    BACKUP.mkdir(parents=True, exist_ok=True)
    changed = 0
    files = 0
    for f in sorted(MODS.rglob("*.ftl")):
        src = f.read_text(encoding="utf-8")
        lines = src.splitlines()
        out: list[str] = []
        i = 0
        file_changed = False
        while i < len(lines):
            line = lines[i]
            m = ATTR_RE.match(line) or KEY_RE.match(line)
            if not m:
                out.append(line)
                i += 1
                continue
            indent = line[: len(line) - len(line.lstrip())]
            key = m.group(1)
            parts = [m.group(2).strip()] if m.group(2).strip() else []
            j = i + 1
            while j < len(lines):
                nxt = lines[j]
                if not nxt.strip():
                    # 空行：只要后面还有缩进行，就仍属于本条目的值
                    k = j + 1
                    while k < len(lines) and not lines[k].strip():
                        k += 1
                    if k < len(lines) and (lines[k].startswith(("    ", "\t")) or lines[k].lstrip().startswith(".")):
                        j = k
                        continue
                    break
                if KEY_RE.match(nxt) or ATTR_RE.match(nxt) or nxt.lstrip().startswith("#"):
                    break
                if nxt.startswith(("    ", "\t")):
                    parts.append(nxt.strip())
                    j += 1
                else:
                    break
            text = " ".join(parts).strip()
            if text and text in cache:
                zh = cache[text]
                if zh != text:
                    file_changed = True
                    changed += 1
                # 原文是多行（靠换行控制排版）时，译文也按相近行宽折行，避免长句溢出屏幕
                orig_lines = len(parts)
                # 含占位符/选择器的条目绝不折行：会把 { $player } 这类记号拦腰截断
                safe_to_wrap = "{" not in zh and "->" not in zh
                if orig_lines > 1 and len(zh) > 30 and safe_to_wrap:
                    width = max(24, round(len(zh) / orig_lines))
                    chunks = [zh[k:k + width] for k in range(0, len(zh), width)]
                    out.append(f"{indent}{key} =")
                    for ch in chunks:
                        out.append(f"{indent}    {ch}")
                else:
                    out.append(f"{indent}{key} = {zh}")
            elif text:
                out.append(f"{indent}{key} = {text}")
            else:
                out.append(line)
            i = j if j > i else i + 1

        if file_changed:
            rel = f.relative_to(MODS)
            dst = BACKUP / rel
            dst.parent.mkdir(parents=True, exist_ok=True)
            dst.write_text(src, encoding="utf-8")   # 总是保存当前（原始）版本
            f.write_text("\n".join(out) + "\n", encoding="utf-8")
            files += 1
    print(f"已改写 {files} 个文件，替换 {changed} 条；备份在 {BACKUP}")


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--scan", action="store_true")
    ap.add_argument("--translate", action="store_true")
    ap.add_argument("--apply", action="store_true")
    a = ap.parse_args()
    WORK.mkdir(parents=True, exist_ok=True)
    info = scan()
    texts = list(info["texts"])
    print(f"扫描：可译 {len(texts)} 条唯一；跳过复杂 {len(info['complex'])} 条")
    if a.scan and not (a.translate or a.apply):
        sys.exit(0)
    cache = translate(texts) if (a.translate or a.apply) else {}
    if a.apply:
        apply(cache)
