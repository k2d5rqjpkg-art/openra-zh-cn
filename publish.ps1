# 发布脚本：把本仓库推到 GitHub 并打 release
#
# 用法：
#   $env:GH_TOKEN = "ghp_xxx"                       # 需要一个有 repo 权限的 token
#   powershell -ExecutionPolicy Bypass -File .\publish.ps1
#
#   # 自定义名字/可见性
#   powershell -ExecutionPolicy Bypass -File .\publish.ps1 -Repo openra-zh-cn -Private:$false
#
# 前置：已在本目录 git init 并提交过（publish 只负责创建远端、push、打 tag、上传 zip）。

param(
  [string]$Owner = "k2d5rqjpkg-art",
  [string]$Repo  = "openra-zh-cn",
  [switch]$Private,
  [string]$Tag   = "v1.0.0"
)

$ErrorActionPreference = "Stop"
$token = $env:GH_TOKEN
if (-not $token) {
  # 回退到工作区的 token 文件
  $f = "D:\HARNESS\.dsh\gh-token.txt"
  if (Test-Path $f) { $token = (Get-Content $f -Raw).Trim() }
}
if (-not $token) { throw "缺 token：设置 `$env:GH_TOKEN 或写入 D:\HARNESS\.dsh\gh-token.txt" }

$headers = @{
  Authorization          = "Bearer $token"
  Accept                 = "application/vnd.github+json"
  "User-Agent"           = "openra-zh-cn-publish"
  "X-GitHub-Api-Version" = "2022-11-28"
}

# 0) 校验 token
$me = Invoke-RestMethod "https://api.github.com/user" -Headers $headers -TimeoutSec 30
Write-Host "token ok: $($me.login)" -ForegroundColor Green

# 1) 建仓库（已存在则跳过）
$payload = @{ name = $Repo; description = "OpenRA 简体中文语言包（含中文字体修复与一键脚本）"; private = [bool]$Private } | ConvertTo-Json
try {
  $r = Invoke-RestMethod "https://api.github.com/user/repos" -Headers $headers -Method Post -Body $payload -ContentType "application/json" -TimeoutSec 60
  Write-Host "已创建仓库: $($r.html_url)" -ForegroundColor Green
} catch {
  Write-Host "创建失败（可能已存在），继续尝试 push: $($_.Exception.Message.Split([char]10)[0])" -ForegroundColor Yellow
}

# 2) push
$remote = "https://x-access-token:$token@github.com/$Owner/$Repo.git"
git remote remove origin 2>$null
git remote add origin $remote
git branch -M main
git push -u origin main 2>&1 | Select-Object -Last 3

# 3) tag
if (-not (git tag -l $Tag)) { git tag -a $Tag -m "OpenRA zh-Hans $Tag" }
git push origin $Tag 2>&1 | Select-Object -Last 2

# 4) 打 zip 上传到 release
$zip = Join-Path $PWD "openra-zh-cn-$Tag.zip"
if (Test-Path $zip) { Remove-Item $zip -Force }
Compress-Archive -Path mods, patches, tools, docs, README.md, LICENSE, manifest.json -DestinationPath $zip -Force

$relBody = @{ tag_name = $Tag; name = "OpenRA 简体中文 $Tag"; body = "OpenRA release-20250330 简体中文语言包。4,081 条目中 3,495 条含中文；含中文字体修复（FreeSans 无 CJK 字形）与一键脚本。" } | ConvertTo-Json
try {
  $rel = Invoke-RestMethod "https://api.github.com/repos/$Owner/$Repo/releases" -Headers $headers -Method Post -Body $relBody -ContentType "application/json" -TimeoutSec 60
  $up = "https://uploads.github.com/repos/$Owner/$Repo/releases/$($rel.id)/assets?name=$(Split-Path $zip -Leaf)"
  Invoke-RestMethod $up -Headers $headers -Method Post -InFile $zip -ContentType "application/zip" -TimeoutSec 300 | Out-Null
  Write-Host "release 已上传: $($rel.html_url)" -ForegroundColor Green
} catch {
  Write-Warning "release 上传失败（仓库已 push，可手动传 zip）: $($_.Exception.Message.Split([char]10)[0])"
}

# 5) 清掉带 token 的 remote，避免泄漏到 .git/config
git remote set-url origin "https://github.com/$Owner/$Repo.git"
Write-Host "完成。remote 已改回无 token 地址。" -ForegroundColor Green
