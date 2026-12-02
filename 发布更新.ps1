param(
  [string]$Message
)

$ErrorActionPreference = "Stop"
Set-Location -LiteralPath $PSScriptRoot

if (-not (Test-Path -LiteralPath ".git")) {
  throw "当前目录不是 Git 仓库：$PSScriptRoot"
}

$siteUrl = "https://li2686.github.io/xjibaobao/"

git add --all
git diff --cached --quiet
if ($LASTEXITCODE -eq 0) {
  Write-Host "没有需要同步的改动。"
  Write-Host "在线页面：$siteUrl"
  exit 0
}

if ([string]::IsNullOrWhiteSpace($Message)) {
  $Message = "更新星钻圣诞树 · $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
}

git commit -m $Message
if ($LASTEXITCODE -ne 0) {
  throw "Git 提交失败。"
}

git push origin main
if ($LASTEXITCODE -ne 0) {
  throw "推送失败，请检查 GitHub 登录状态。"
}

Write-Host ""
Write-Host "已同步到 GitHub，Pages 会自动更新同一链接："
Write-Host $siteUrl
