# 发布说明

本仓库有两条发布路径：

| 方式 | 状态 |
|---|---|
| `publish_api.py`（GitHub Git Data REST API） | ✅ **本机可用**，2026-11-28 用它发布了 v1.0.0 |
| `publish.ps1`（git push） | ❌ 本机 git 协议到 github.com 会卡死（15 秒无响应），仅留作备用 |

原因：本机 HTTPS 到 `api.github.com` 畅通（200），但 `github.com` 的 git 传输层被卡。
所以更新内容请用：

```powershell
$env:GH_TOKEN = "ghp_xxx"
python D:\HARNESS\openra-cn\publish_api.py
```

注意：API 提交会产生**独立于本地 git 的历史**（本地提交与远端不是一条链），
以远端为准；本地仓库只用来 `git ls-files` 取文件清单。
