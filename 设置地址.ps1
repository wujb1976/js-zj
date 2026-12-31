param(
    [Parameter(Mandatory = $true)][string]$User,
    [Parameter(Mandatory = $true)][string]$Repo
)
# 把 api.json 里的「你的用户名 / 仓库名」替换成实际 GitHub 用户名和仓库名
$file = Join-Path $PSScriptRoot 'api.json'
$json = Get-Content -LiteralPath $file -Raw -Encoding UTF8
$json = $json.Replace('你的用户名', $User).Replace('仓库名', $Repo)
Set-Content -LiteralPath $file -Value $json -Encoding UTF8 -NoNewline
Write-Host "已改为: https://$User.github.io/$Repo/api.json"
Write-Host "同时已同步 js 绝对地址，直接推送即可。"
