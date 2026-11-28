"""第三遍：处理 Fluent 选择器（{ $n -> [one] ... *[other] ... }）与专有名词。

策略：
  * 选择器结构必须原样保留：`{ $var ->`、`[one]`、`*[other]`、结尾 `}`；
  * 只翻译分支里的自然语言；
  * 中文没有单复数，[one] 与 *[other] 可写同一句译文（结构仍保留以维持语法合法）；
  * 专有名词（OpenRA/GDI/Nod/APM 等）走映射表，不做机翻。
"""
from __future__ import annotations

import json
import re
import sys
import time

sys.path.insert(0, r"D:\HARNESS\openra-cn")
from translate_openra import CACHE, MODS, api_key  # noqa: E402

KEY = re.compile(r"^([A-Za-z0-9_.\-]+)\s*=\s?(.*)$")
ATTR = re.compile(r"^(\s+\.[A-Za-z0-9_\-]+)\s*=\s?(.*)$")

# 专有名词固定译法（中文 C&C 圈的通行叫法）
PROPER = {
    "GDI": "全球防御组织",
    "Nod": "Nod兄弟会",
    "APM": "APM",
    "OpenRA": "OpenRA",
    "ID": "ID",
    "HAL 9001": "HAL 9001",
    "Nikoomba": "尼库姆巴",
}

# 选择器骨架里必须保留的记号
MUST_KEEP = ["{ $", "->", "[one]", "*[other]", "[other]", "}"]


def collect_selectors() -> list[str]:
    out: set[str] = set()
    for f in sorted(MODS.rglob("*.ftl")):
        lines = f.read_text(encoding="utf-8").splitlines()
        i = 0
        while i < len(lines):
            m = ATTR.match(lines[i]) or KEY.match(lines[i])
            if not m:
                i += 1
                continue
            blk = [m.group(2)]
            j = i + 1
            while j < len(lines) and lines[j].startswith(("    ", "\t")) and not ATTR.match(lines[j]):
                blk.append(lines[j].strip()); j += 1
            val = " ".join(x.strip() for x in blk).strip()
            if val and "->" in val:
                out.add(val)
            i = j if j > i else i + 1
    return sorted(out)


def translate_selector(key: str, text: str) -> str:
    payload = {
        "model": "deepseek-flash",
        "temperature": 0.1,
        "response_format": {"type": "json_object"},
        "messages": [
            {"role": "system", "content":
             "你在翻译游戏 UI 里的 Fluent 复数选择器。规则：\n"
             "1) 只输出 JSON {\"t\": \"译文\"}；\n"
             "2) 必须原样保留所有结构记号：`{ $变量 ->`、`[one]`、`*[other]`、`[other]`、末尾的 `}`；\n"
             "3) 专有名词按表：GDI=全球防御组织，Nod=Nod兄弟会，OpenRA=OpenRA，APM=APM；\n"
             "4) 中文没有单复数，[one] 与 *[other] 两种分支可以给相同译文，但**两个分支都要保留**；\n"
             "5) 自然语言部分译成简洁的简体中文，变量 { $x } 原样保留。"},
            {"role": "user", "content": json.dumps({"s": text}, ensure_ascii=False)},
        ],
    }
    import urllib.request
    req = urllib.request.Request(
        "https://api.deepseek.com/chat/completions",
        data=json.dumps(payload).encode("utf-8"),
        headers={"Content-Type": "application/json", "Authorization": f"Bearer {key}"},
        method="POST",
    )
    with urllib.request.urlopen(req, timeout=120) as r:
        body = json.loads(r.read().decode("utf-8"))
    return json.loads(body["choices"][0]["message"]["content"]).get("t", "")


def main() -> None:
    cache: dict[str, str] = json.loads(CACHE.read_text(encoding="utf-8")) if CACHE.exists() else {}
    md = api_key()

    # 1) 专有名词
    changed = 0
    for en, zh in PROPER.items():
        if en != zh:
            cache[en] = zh
            changed += 1
    print(f"专有名词映射 {changed} 条")

    # 2) 选择器
    sels = collect_selectors()
    todo = [s for s in sels if s not in cache]
    print(f"选择器共 {len(sels)} 条，待译 {len(todo)}")
    ok = fail = 0
    for i, s in enumerate(todo, 1):
        for attempt in range(3):
            try:
                zh = translate_selector(md, s)
                missing = [k for k in MUST_KEEP if k in s and k not in zh]
                if not missing and zh:
                    cache[s] = zh
                    ok += 1
                    print(f"  [{i}/{len(todo)}] ok")
                else:
                    fail += 1
                    print(f"  [{i}/{len(todo)}] 结构缺失 {missing}，跳过")
                break
            except Exception as e:
                print(f"  重试 {attempt+1}: {type(e).__name__} {str(e)[:60]}")
                time.sleep(2)

    CACHE.write_text(json.dumps(cache, ensure_ascii=False, indent=1), encoding="utf-8")
    print(f"完成：成功 {ok}，跳过 {fail}，缓存 {len(cache)}")


if __name__ == "__main__":
    main()
