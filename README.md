# OpenRA 简体中文语言包 / Simplified Chinese language pack for OpenRA

> 适用版本 / Target: **OpenRA release-20250330**
> 状态 / Status: **3,645 个有值条目中 3,522 条含中文（96.6%）；总条目 4,081（含 436 个纯属性键）。占位符 100% 完整**

## 这是什么

给 OpenRA（开源红警 / 泰伯利亚黎明 / 沙丘 2000 引擎）用的简体中文文案 + 中文字体修复。

**为什么需要它**：OpenRA 的界面文案是 Fluent 格式（`mods/*/fluent/*.ftl`），但官方**没有内置中文**，而且自带的
`FreeSans` 字体**不含汉字字形** —— 光把文案翻成中文会显示成方块（□□□）。本包同时解决"文案"和"字体"两件事。

## 覆盖范围

| 项 | 数量 |
|---|---|
| 已翻译 `.ftl` 文件 | 39（含 3 个 mod + 3 个 content mod + 12 张地图简报） |
| 条目总数 | 4,081（其中 436 个是只有 `.attr` 的键） |
| 含中文的条目 | **3,522 / 3,645 = 96.6%**（按有值条目算） |
| 未译部分 | 123 处，全部是 `OpenRA`/`APM`/`GDI`/`HAL 9001`/`Alt`·`Ctrl`·`Shift`·`Esc`/`50%`/符号，不需要翻译 |
| 占位符完整性 | 160 条含 `{ $var }` 的条目，变量集合 100% 保留（脚本校验） |
| Fluent 选择器 | 25 条 `{ $n -> [one] … *[other] … }` 已译，结构保留 |

## 字体二选一（效果对比）

OpenRA 自带 FreeSans 无 CJK 字形，必须换字体。仓库带两种方案，用脚本一键切换：

```powershell
powershell -ExecutionPolicy Bypass -File .\tools\font-select.ps1 -Font YaHei   # 微软雅黑（默认，字形更圆润）
powershell -ExecutionPolicy Bypass -File .\tools\font-select.ps1 -Font SimHei  # 黑体（更紧凑，按钮更不挤）
```

![字体对比](docs/screenshots/font-compare.jpg)

| | 黑体 SimHei | 微软雅黑 Microsoft YaHei |
|---|---|---|
| 字重 | 均匀、紧凑 | 略宽、圆润 |
| 按钮占用 | 更省空间 | 长词可能贴边 |
| 文件 | `simhei.ttf` 9.3 MB | `msyh.ttc` 18.8 MB |
| 适用 | 小分辨率、密集 UI | 1080p 以上、追求观感 |

## 安装

需要先装好 OpenRA 并至少启动过一次（会下载原版素材）。

```powershell
git clone <this repo>
cd openra-zh-cn
powershell -ExecutionPolicy Bypass -File .\tools\apply-cn.ps1
```

脚本做三件事：复制 `SimHei.ttf` → 改 6 个 `mod.yaml` 的 `Fonts:` 段 → 用 `manifest.json` 同目录的译文缓存改写 39 个 `.ftl`。
**不联网**，约 3 秒。装完重启游戏。

手动安装（不想跑脚本）：把 `mods/` 覆盖到 `C:\Program Files\OpenRA\mods\`，再把 `C:\Windows\Fonts\simhei.ttf`
复制成 `mods\common\SimHei.ttf`，并把 `mods/{ra,cnc,d2k,ra-content,cnc-content,d2k-content}/mod.yaml`
里的 `common|FreeSans.ttf` / `common|FreeSansBold.ttf` 改成 `common|SimHei.ttf`。

## 还原

```powershell
# 安装前先备份原文件（apply-cn.ps1 会自动备份到 %TEMP%\openra-cn-backup）
Copy-Item "$env:TEMP\openra-cn-backup\*" "C:\Program Files\OpenRA\mods\" -Recurse -Force
Remove-Item "C:\Program Files\OpenRA\mods\common\SimHei.ttf"
```

## 已知限制

| 项 | 说明 |
|---|---|
| 版本敏感 | 只针对 `release-20250330`；升级后新条目会保持英文 |
| 字体排期 | SimHei 比 FreeSans 宽，个别按钮可能略挤，可自行改 `Size` 或换 `msyh.ttc` |
| 长句折行 | 原文用换行控制排版的多行值，译文按原行数折行；含 `{ $var }` 的不折行以免截断占位符 |
| 官方语言切换 | 上游还没启用语言选择（`Game.Settings` 无 `Language`），所以本包是**直接替换英文文案**，不是语言包插件 |

## 许可

翻译文本衍生于 OpenRA 的 Fluent 文件（OpenRA 本体为 GPL-3.0），因此本仓库同样以 **GPL-3.0** 发布，见 `LICENSE`。

## 目录

```
mods/           已翻译的 39 个 .ftl（保持 OpenRA 的目录结构）
patches/        与英文原版的 git 风格 diff
tools/          apply-cn.ps1 与翻译脚本（可复用到别的 Fluent 项目）
docs/           给上游的 issue/PR 草稿（说明字体坑与语言开关缺失）
manifest.json   逐文件 keys / 已译数 / 覆盖率
```

## 相关讨论 / Community posts

- 上游 issue（官方 Translation support 线程，我贴了字体与覆盖率数据）：
  https://github.com/OpenRA/OpenRA/issues/10475#issuecomment-7246751887
- 中文社区宣传稿（可直接粘）：`docs/community-post-tieba.txt`（贴吧口播版）、`docs/community-post-bilibili.txt`（专栏/公众号版）
- 英文论坛稿：`docs/forum-post.txt`
