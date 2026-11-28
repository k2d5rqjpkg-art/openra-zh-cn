# OpenRA 汉化一键重打（重装或更新后跑一次即可）
#
# 用法：右键「使用 PowerShell 运行」，或：
#   powershell -ExecutionPolicy Bypass -File D:\HARNESS\openra-cn\apply-cn.ps1
#
# 做三件事：
#   1) 把 SimHei.ttf 放进 mods\common（OpenRA 自带 FreeSans 没有中文字形 → 会显示方块）
#   2) 把 ra/cnc/d2k 三个 mod.yaml 的 Fonts 段指向 SimHei
#   3) 用已缓存的译文改写所有 .ftl（译文缓存在 translations.json，无需重新调 API）
param(
  [string]$Install = "C:\Program Files\OpenRA",
  [switch]$Retranslate      # 想重译时加这个参数（会调 DeepSeek，约 5 分钟）
)

$ErrorActionPreference = "Stop"
$work = "D:\HARNESS\openra-cn"
$mods = Join-Path $Install "mods"

if (-not (Test-Path $mods)) { throw "找不到 $mods，确认 OpenRA 装在 $Install" }

# 1) 字体
$simhei = "C:\Windows\Fonts\simhei.ttf"
if (-not (Test-Path $simhei)) { throw "系统缺 simhei.ttf（黑体）" }
Copy-Item $simhei (Join-Path $mods "common\SimHei.ttf") -Force
Write-Host "[1/3] SimHei.ttf 已就位" -ForegroundColor Cyan

# 2) mod.yaml 字体映射（先备份）
$bak = Join-Path $work "backup\modyaml"
New-Item -ItemType Directory -Force $bak | Out-Null
foreach ($mod in @("ra", "cnc", "d2k")) {
  $f = Join-Path $mods "$mod\mod.yaml"
  if (-not (Test-Path $f)) { continue }
  $copy = Join-Path $bak "$mod-mod.yaml"
  if (-not (Test-Path $copy)) { Copy-Item $f $copy -Force }
  $t = [System.IO.File]::ReadAllText($f)
  $t = $t -replace 'common\|FreeSansBold\.ttf', 'common|SimHei.ttf'
  $t = $t -replace 'common\|FreeSans\.ttf', 'common|SimHei.ttf'
  [System.IO.File]::WriteAllText($f, $t, (New-Object System.Text.UTF8Encoding($false)))
  Write-Host "[2/3] $mod\mod.yaml 字体已改" -ForegroundColor Cyan
}

# 3) 文案
Push-Location $work
try {
  if ($Retranslate -or -not (Test-Path (Join-Path $work "translations.json"))) {
    python translate_openra.py --translate
  }
  python translate_openra.py --apply
} finally {
  Pop-Location
}
Write-Host "[3/3] 文案已写入。重启游戏生效。" -ForegroundColor Green
