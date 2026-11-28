param(
  [ValidateSet("SimHei", "YaHei")]
  [string]$Font = "YaHei",
  [string]$Install = "C:\Program Files\OpenRA"
)

# Switch OpenRA UI font between SimHei (HeiTi) and YaHei (Microsoft YaHei).
# Both need to exist under mods\common; this script copies from Windows\Fonts on demand.

$ErrorActionPreference = "Stop"
$mods = Join-Path $Install "mods"
if (-not (Test-Path $mods)) { throw "OpenRA not found at $Install" }

$map = @{
  SimHei = @{ From = "C:\Windows\Fonts\simhei.ttf"; To = "SimHei.ttf";          Target = "common|SimHei.ttf" }
  YaHei  = @{ From = "C:\Windows\Fonts\msyh.ttc";   To = "MicrosoftYaHei.ttc";  Target = "common|MicrosoftYaHei.ttc" }
}
$cfg = $map[$Font]

if (-not (Test-Path $cfg.From)) { throw "Font file missing: $($cfg.From)" }
Copy-Item $cfg.From (Join-Path $mods ("common\" + $cfg.To)) -Force
Write-Host "[1/2] $($cfg.To) in place" -ForegroundColor Cyan

# Collect every mod.yaml that declares fonts, then point them at the chosen file.
$candidates = @("ra", "cnc", "d2k", "ra-content", "cnc-content", "d2k-content")
$patched = 0
foreach ($mod in $candidates) {
  $f = Join-Path $mods "$mod\mod.yaml"
  if (-not (Test-Path $f)) { continue }
  $t = [System.IO.File]::ReadAllText($f)
  if ($t -notmatch "(?m)^Fonts:") { continue }
  foreach ($other in @("common|SimHei.ttf", "common|MicrosoftYaHei.ttc", "common|FreeSans.ttf", "common|FreeSansBold.ttf")) {
    $t = $t.Replace($other, $cfg.Target)
  }
  [System.IO.File]::WriteAllText($f, $t, (New-Object System.Text.UTF8Encoding($false)))
  $patched++
  Write-Host "[2/2] $mod\mod.yaml -> $($cfg.Target)" -ForegroundColor Cyan
}
Write-Host "Done. $patched mod.yaml updated. Restart the game." -ForegroundColor Green
