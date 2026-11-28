# Issue / PR 草稿：OpenRA 简体中文文案（zh-Hans）

> 用途：向上游说明「本地化框架已在、但入口没开」，并附上可用文案。
> 语言建议：英文（上游习惯），下面给英文正文 + 中文备注。

## 标题

Enable localisation (or at least document it) and add a zh-Hans translation set

## 正文（英文，可直接粘）

Hi — I spent some time trying to run OpenRA in Simplified Chinese and found that the
Fluent plumbing is already in place, but there is no way to select a language.

**What I verified** (release-20250330, Windows):

- `mods/*/fluent/*.ftl` exist and are loaded; replacing their values with Chinese renders
  correctly once the font is swapped (see below).
- `Game.Settings` has no `Language` field, and `settings.yaml` has no `Player.Language`
  entry — so the `.ftl` files are effectively English-only.
- `openra.net` wiki "Translation" states localisation support is currently disabled.

**The font trap** (worth documenting regardless):

OpenRA's UI fonts are `mods/common/FreeSans.ttf` and `FreeSansBold.ttf`. FreeSans has no
CJK glyphs, so Chinese strings render as tofu boxes (□□□). Any non-Latin translation
needs a font swap via the `Fonts:` block in `mods/{ra,cnc,d2k}/mod.yaml`, e.g. to
`SimHei.ttf` / `msyh.ttc`. It might be worth documenting this for future translators.

**What I have**

A zh-Hans translation set for release-20250330: 39 `.ftl` files, 4,081 entries, 3,495
translated (85.6%); the remainder are proper nouns (OpenRA, GDI, Nod, APM) and numbers.
All `{ $var }` placeholders preserved (validated programmatically). 25 Fluent selector
strings (`{ $n -> [one] ... }`) were deliberately left in English to avoid breaking
syntax.

**Ask**

1. If you want to accept translations: expose a language setting (or load culture-specific
   files like `chrome.zh-Hans.ftl` when the OS locale is Chinese) and I'll send a patch.
2. If not: would you accept a small doc note in the wiki pointing at the font requirement
   and the fact that values can be translated by hand? I can also publish the set as a
   community language pack so people can drop it in without touching the engine.

Happy to open a PR against `bleed` for either path.

## 中文备注（自己看）

- 我没直接发 PR：上游没有语言切换入口，单提交 `zh-Hans` 文件不会被加载，属于无效改动。
- 两条可行路径：① 引擎加语言开关（几行代码）；② 只加文档说明 + 社区语言包。
- 我们的资产已经整理好：`pack/mods/`、`patches/openra-zh-Hans.patch`、`manifest.json`。
