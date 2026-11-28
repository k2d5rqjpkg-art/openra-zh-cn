# OpenRA 中文语言包 · 论坛发帖草稿（未发送）

> 目标版块：OpenRA 官方论坛（forum.openra.net）或贴吧/Reddit
> 前提：**发帖是外部动作，需本人确认后再发**。这里只备稿。

---

## 标题（可选一）

1. OpenRA release-20250330 简体中文语言包（含字体修复，附一键脚本）
2. 给 OpenRA 做了一份简体中文汉化：96.6% 覆盖，顺手把字体坑填了

## 正文

玩红警的老玩家应该都有同感：OpenRA 的引擎很现代，但界面是纯英文，父母辈/老同学一上手就劝退。
于是我给它做了一份简体中文文案，并且把"为什么光翻译没用"那个坑一起填了。

**成品**

- 覆盖 release-20250330：39 个 `.ftl`，有值条目 3,645 条中 3,522 条译成中文（96.6%）
- 剩余 123 处是 `OpenRA` / `APM` / `GDI` / `HAL 9001` / `Alt`·`Ctrl`·`Esc` / 数字与符号，不需要翻
- 含 `{ $var }` 占位符的 160 条全部通过脚本校验，变量零丢失；25 条 Fluent 选择器结构完整保留

**那个坑：字体**

只替换 `.ftl` 会满屏方块（□□□）。原因是 OpenRA 界面字体固定为 `mods/common/FreeSans.ttf`，
它没有 CJK 字形。正确做法是换字体：

```yaml
# mods/{ra,cnc,d2k,ra-content,cnc-content,d2k-content}/mod.yaml
Fonts:
    Small:
        Font: common|SimHei.ttf     # 把 SimHei.ttf 放进 mods/common/
```

注意 `*-content` 是独立 mod，各有一份字体配置，漏改会让「安装内容」弹窗继续显示方块。

**安装**

```powershell
git clone https://github.com/k2d5rqjpkg-art/openra-zh-cn.git
cd openra-zh-cn
powershell -ExecutionPolicy Bypass -File .\tools\apply-cn.ps1
```

脚本会备份原文件、复制字体、改 6 个 mod.yaml、改写 39 个 .ftl，不联网，约 3 秒。重启游戏生效。

**字体可选**

我同时对比了黑体与微软雅黑，仓库里带了切换脚本，效果见 `docs/screenshots/font-compare.jpg`：

```powershell
powershell -ExecutionPolicy Bypass -File .\tools\font-select.ps1 -Font YaHei   # 微软雅黑（默认）
powershell -ExecutionPolicy Bypass -File .\tools\font-select.ps1 -Font SimHei  # 黑体
```

**已知限制**

- 上游还没启用语言切换（`Game.Settings` 没有 `Language` 字段），所以这是"直接替换英文文案"，不是可选语言包
- 只针对 `release-20250330`，升级后新条目会保持英文
- SimHei 比 FreeSans 宽，个别按钮可能略挤，可自行调 `Size`

**想要的两件事**

1. 官方如果愿意，我可以整理成 `zh-Hans` 文件 + 一个按系统语言加载的开关（补丁我可以写）
2. 谁发现漏译/错译，直接提 issue，我改

---

## 发帖前自查

- [ ] 仓库已公开可访问（否则链接无效）
- [ ] release zip 已上传
- [ ] 帖子里的版本号与实际一致（`release-20250330`）
- [ ] 说明「非官方、与 EA 无关」
