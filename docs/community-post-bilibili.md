# B站专栏 / 公众号版（可编辑后发）

> 目标：B站专栏、微信公众号、知乎
> 结构：钩子 → 问题 → 解决 → 教程 → 技术细节（可跳过）→ 号召
> 配图位置已标注，图片取自 `docs/screenshots/`

---

## 标题备选

1. 满屏方块？我花一天时间给开源红警做了中文补丁
2. 开源红警汉化实录：翻译 3522 条文案只用了 1 小时，字体坑花了一整天
3. 不只是翻译：给 OpenRA 做中文包，顺便解决了一个存在十年的老问题

---

## 正文

1996 年的红警，今天的新电脑装不上；但有个项目把它按 2026 年的标准重写了一遍，GitHub 上 1.78 万星，叫 **OpenRA**。

它免费、开源、能联机、win10 宽屏开箱即用。唯一的门槛：**界面全是英文**。

我把它的界面完整汉化了。

![主菜单](screenshots/menu-yahei.jpg)

### 一、先说我踩的坑：翻译没用

第一版我直接把 39 个文案文件（`.ftl`，Fluent 格式）翻译成中文，兴冲冲进游戏——

**满屏方块。** □□□□□

不是编码问题（文件一直是 UTF-8）。是 OpenRA 的界面字体固定写死在 `mod.yaml` 里：

```yaml
Fonts:
    Small:
        Font: common|FreeSans.ttf     # 这个字体没有汉字
```

FreeSans 是拉丁字体，没有 CJK 字形，所以中文渲染不出来。

换字体之后：

![字体对比](screenshots/font-compare.jpg)

### 二、还有一个更隐蔽的坑

换完 `ra/cnc/d2k` 三个 mod.yaml，界面全中文了，我以为收工。

结果点进《泰伯利亚黎明》，"安装内容"弹窗还是方块。

原因：`ra-content`、`cnc-content`、`d2k-content` 这三个**内容 mod 是独立的，各自有一份完整的 Fonts 配置**。一共要改 **6 个** mod.yaml，漏一个就有一块区域是方块。

### 三、成果

| 项目 | 数字 |
|---|---|
| 翻译文件 | 39 个 `.ftl` |
| 条目总数 | 4,081 |
| 有值条目中已译 | **3,522 / 3,645 = 96.6%** |
| 带变量条目校验 | 160 条，变量零丢失 |
| Fluent 复数选择器 | 25 条，结构完整保留 |
| 未翻译部分 | 123 处，全是 OpenRA/APM/GDI/Alt+Ctrl/数字符号 |

### 四、安装（三种人三种装法）

**A. 只想玩**

打开 → 下载最新 release 的 zip → 解压 → 右键 `tools/apply-cn.ps1` → 用 PowerShell 运行 → 重启游戏。

[github.com/k2d5rqjpkg-art/openra-zh-cn/releases/latest](https://github.com/k2d5rqjpkg-art/openra-zh-cn/releases/latest)

**B. 会用命令行**

```powershell
git clone https://github.com/k2d5rqjpkg-art/openra-zh-cn.git
cd openra-zh-cn
powershell -ExecutionPolicy Bypass -File .\tools\apply-cn.ps1
```

**C. 想换字体**

```powershell
powershell -ExecutionPolicy Bypass -File .\tools\font-select.ps1 -Font YaHei   # 微软雅黑
powershell -ExecutionPolicy Bypass -File .\tools\font-select.ps1 -Font SimHei  # 黑体
```

### 五、技术细节（不想看的可以直接跳到结尾）

**翻译怎么做的**

不是手工敲 3500 条。写了流水线：扫描 `.ftl` → 去重（4081 条里只剩 2540 条唯一串）→ 分批送 DeepSeek 翻译（JSON 进出，6 并发）→ 写回。

写回这步有几个坑，都是实际踩出来的：

1. **占位符不能折行**。`{ $player } has joined` 这种，按宽度自动折行会把 `{ $player }` 从中间截断，游戏里就显示成乱码。所以含变量的条目一律不折行。
2. **多段落的值要连着吃完**。原文件里一个条目的值可能跨好几行、中间还夹空行，解析器遇到空行就停，会留下悬空的英文。
3. **首行合并后长句会溢出屏幕**。原文靠换行控制排版，压成一行后"安装内容"弹窗那行字直接冲出画面。解法：按原行数重新折行。

**验证方式**

- 占位符：比对译文与原文的 `$变量` 集合，160 条全部一致
- 覆盖率：脚本统计每条的 `.attr`/`= value`，含 CJK 才算已译
- 实机：截图核对了 RA 主菜单、TD 内容安装弹窗、TD 主菜单

### 六、为什么没提 PR 给官方

查过了：

- 官方 wiki 明写 localisation **currently disabled**
- 引擎里 `Game.Settings` 没有 `Language` 字段
- 主仓库 issue #10475（Translation support）里，剩下的待办就是 **Per language font initialisation** —— 正好是我踩的这个坑

所以现在是"社区语言包"形态：直接替换英文文件。我也把字体发现和覆盖率数据贴到那个 issue 下面了，官方如果开语言开关，这些文案能直接用。

### 七、最后

OpenRA 本身值得玩。它不是模拟器，是把 1996 年的规则按现在的标准重写：移动攻击、战争迷雾、单位升星、录像回放、官方服务器直接联机（我测的时候 345 个房间挂着）。

免费的，64 位 Windows 7 以上就能跑，安装包 58MB。

现在它有中文了。

**下载**：[github.com/k2d5rqjpkg-art/openra-zh-cn](https://github.com/k2d5rqjpkg-art/openra-zh-cn)

觉得有用点个赞，有问题直接提 issue。

---

## 发布前替换

- 图片路径 `screenshots/xxx.jpg` 是仓库内相对路径，上传到 B站/公众号时需重新上传配图
- 如果放公众号，`#` 标题层级会失效，改用加粗
- 结尾可加一句"本文用到的脚本与全部译文以 GPL-3.0 开源"
