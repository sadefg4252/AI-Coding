# newfile.ps1 —— 一键创建「今天的学习文件」：名字直接是归档格式，内容只有一行创建时间
# 用法：右键收件箱空白处 -> 新建 Python 学习文件；或双击 tools\新建学习文件.bat；或直接跑本脚本
param(
    [string]$TargetDir = ''
)
$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
if (-not $TargetDir) { $TargetDir = Join-Path $repo '收件箱' }
if (-not (Test-Path -LiteralPath $TargetDir)) { Write-Host '目标文件夹不存在:' $TargetDir; exit 1 }

$Anchor = Get-Date '2026-11-27'   # day1 锚点，和 sync.ps1 保持一致
$today = Get-Date -Format 'yyyy-MM-dd'

# 扫仓库（含收件箱）今天已占用的基数、子号和文件名个数
$usedSuf = @{}
$usedStem = 0
Get-ChildItem -Path $repo -Recurse -Filter 'day*.py' -File -ErrorAction SilentlyContinue | ForEach-Object {
    if ($_.Name -match ('^day(\d+)(?:-(\d+))?_' + [regex]::Escape($today) + '_')) {
        $b = [int]$Matches[1]
        if (-not $usedSuf.ContainsKey($b)) { $usedSuf[$b] = @() }
        $s = 0
        if ($Matches[2]) { $s = [int]$Matches[2] }
        $usedSuf[$b] += $s
        $usedStem++
    }
}

# 基数：仓库今天已有归档就听仓库的，否则按锚点日期推算
$base = 0
foreach ($b in $usedSuf.Keys) { if ($b -gt $base) { $base = $b } }
if ($base -eq 0) { $base = ([datetime]$today - $Anchor).Days + 1; if ($base -lt 1) { $base = 1 } }

# 子号：今天该基数下最小的没被占用的号（第一个不加后缀）
$suf = 0
while ($usedSuf[$base] -contains $suf) { $suf++ }

# 文件名主体：和你之前一模一样 —— 新建 Python 源文件.py / (2).py ...
$stem = '新建 Python 源文件.py'
if ($usedStem -gt 0) { $stem = '新建 Python 源文件 (' + ($usedStem + 1) + ').py' }

$dayPart = 'day{0:d2}' -f $base
if ($suf -gt 0) { $dayPart += "-$suf" }
$name = "${dayPart}_${today}_${stem}"
$dest = Join-Path $TargetDir $name
if (Test-Path -LiteralPath $dest) { Write-Host '已经存在:' $name; exit 1 }

$now = Get-Date -Format 'yyyy-MM-dd HH:mm'
Set-Content -LiteralPath $dest -Value ("# $now") -Encoding UTF8
Write-Host "已创建: $name"