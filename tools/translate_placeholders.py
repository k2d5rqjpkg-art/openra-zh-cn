"""第二遍：翻译含占位符 { $var } 但不含 Fluent 选择器（->）的条目。

选择器条目（`{ $n -> [one] ... *[other] ... }`）结构复杂，机械翻译容易破坏语法，
本脚本跳过它们（保持英文），并在输出里报告数量。
"""
from __future__ import annotations

import json
import pathlib
import re
import sys

sys.path.insert(0, r"D:\HARNESS\openra-cn")
from translate_openra import MODS, CACHE, api_key, call_deepseek, PLACEHOLDER  # noqa: E402

KEY = re.compile(r"^([A-Za-z0-9_.\-]+)\s*=\s?(.*)$")
ATTR = re.compile(r"^(\s+\.[A-Za-z0-9_\-]+)\s*=\s?(.*)$")


def collect() -> tuple[list[str], int]:
    texts: set[str] = set()
    skipped = 0
    for f in sorted(MODS.rglob("*.ftl")):
        for line in f.read_text(encoding="utf-8").splitlines():
            m = ATTR.match(line) or KEY.match(line)
            if not m:
                continue
            v = m.group(2).strip()
            if not v or "{" not in v:
                continue
            if "->" in v:
                skipped += 1
                continue
            texts.add(v)
    return sorted(texts), skipped


def main() -> None:
    texts, skipped = collect()
    cache: dict[str, str] = json.loads(CACHE.read_text(encoding="utf-8")) if CACHE.exists() else {}
    todo = [t for t in texts if t not in cache]
    print(f"含占位符待译 {len(todo)} 条（跳过选择器 {skipped} 条）")

    batches, cur, size = [], [], 0
    for t in todo:
        if size + len(t) > 1500 and cur:
            batches.append(cur); cur, size = [], 0
        cur.append(t); size += len(t) + 1
    if cur:
        batches.append(cur)

    key = api_key()
    ok = fail = 0
    for i, batch in enumerate(batches, 1):
        for attempt in range(3):
            try:
                got = call_deepseek(key, batch)
                for src, dst in got.items():
                    need = PLACEHOLDER.findall(src)
                    if all(p in dst for p in need) and "{" in dst:
                        cache[src] = dst; ok += 1
                    else:
                        fail += 1
                print(f"  批 {i}/{len(batches)} 完成（成功 {ok} / 回退 {fail}）", flush=True)
                break
            except Exception as e:
                print(f"  重试 {attempt+1}: {type(e).__name__} {str(e)[:70]}", flush=True)
                import time; time.sleep(2 + attempt * 3)

    CACHE.write_text(json.dumps(cache, ensure_ascii=False, indent=1), encoding="utf-8")
    print(f"缓存总条目 {len(cache)}")


if __name__ == "__main__":
    main()
