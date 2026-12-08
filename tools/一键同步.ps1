# 一键同步.ps1
# 用法：把今天的代码放进「收件箱」文件夹，然后双击 tools/一键同步.bat。
# 它会：自动分类 -> 改名 -> git 提交 -> git 推送。
param(
    [string]$Message = "",
    [switch]$DryRun
)
$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
Set-Location $repo

# ========== 分类规则：从上往下，先匹配先赢；想改分类就改这张表 ==========
$Rules = @(
    @{ Keywords = @('判断', '循环', '布尔', '比较'); Folder = '06_流程控制' },
    @{ Keywords = @('输入', 'input');               Folder = '05_输入与交互' },
    @{ Keywords = @('字符串', '格式化', '拼接');     Folder = '04_字符串' },
    @{ Keywords = @('运算符');                      Folder = '03_运算符' },
    @{ Keywords = @('变量', '数据类型', '标识符', '转换'); Folder = '02_变量与数据类型' },
    @{ Keywords = @('print', '注释', '输出');       Folder = '01_初识Python' }
)
$DefaultFolder = '99_学习日常'
$Inbox = Join-Path $repo '收件箱'

function Get-Category([string]$text) {
    foreach ($r in $Rules) {
        foreach ($k in $r.Keywords) {
            if ($text.Contains($k)) { return $r.Folder }
        }
    }
    return $DefaultFolder
}

# ========== 下一个 day 编号 ==========
$maxDay = 0
Get-ChildItem -Path $repo -Recurse -Filter 'day*.py' -File -ErrorAction SilentlyContinue | ForEach-Object {
    if ($_.Name -match '^day(\d+)') {
        $n = [int]$Matches[1]
        if ($n -gt $maxDay) { $maxDay = $n }
    }
}
$nextDay = $maxDay + 1

# ========== 1) 收件箱里的新文件：分类、改名、移走 ==========
$moved = @()
if (Test-Path $Inbox) {
    $files = Get-ChildItem -Path $Inbox -File |
        Where-Object { $_.Name -ne '把今天的文件放这里.txt' } |
        Sort-Object LastWriteTime
    $dayNo = $nextDay
    foreach ($f in $files) {
        $text = $f.Name
        if ($f.Extension -eq '.py') {
            $text += "`n" + (Get-Content -Path $f.FullName -Raw -Encoding UTF8)
        }
        $cat = Get-Category $text
        $newName = "day{0:d2}_{1}_{2}" -f $dayNo, (Get-Date -Format 'yyyy-MM-dd'), $f.Name
        $dest = Join-Path (Join-Path $repo $cat) $newName
        $moved += "$cat/$newName"
        if (-not $DryRun) { Move-Item -LiteralPath $f.FullName -Destination $dest }
        Write-Host "  [分类] $($f.Name)  ->  $cat/$newName"
        $dayNo++
    }
}

# ========== 2) 提交 ==========
if (-not $DryRun) { git add -A }
$staged = @(git diff --cached --name-only 2>$null)
$ahead = 0
git rev-list origin/main..HEAD --count 2>$null | ForEach-Object { $ahead = [int]$_ }
if ($LASTEXITCODE -ne 0) { $ahead = -1 }   # 本地没有 origin/main 引用时，按「有东西要推」处理

if ($staged.Count -eq 0 -and $ahead -le 0) {
    Write-Host '没有新内容，不用上传。'
    exit 0
}

if ($Message -eq '') {
    $Message = "$(Get-Date -Format 'yyyy年M月d日') 学习打卡"
    if ($moved.Count -gt 0) { $Message += '：' + ($moved -join '、') }
}
if (-not $DryRun) {
    git commit -m $Message | Out-Null
    Write-Host "  [提交] $Message"
}

# ========== 3) 推送（自动探测本机代理，Clash 开着就走代理） ==========
$useProxy = $false
$tc = New-Object System.Net.Sockets.TcpClient
try { $tc.Connect('127.0.0.1', 7897); $useProxy = $true } catch { } finally { $tc.Close() }
if ($useProxy) {
    $env:HTTP_PROXY  = 'http://127.0.0.1:7897'
    $env:HTTPS_PROXY = 'http://127.0.0.1:7897'
    Write-Host '  [网络] 走本机代理 127.0.0.1:7897'
}
if (-not $DryRun) {
    git push origin main
    if ($LASTEXITCODE -ne 0) {
        Write-Host ''
        Write-Host '推送失败。常见原因：网没通 / Clash 没开 / 凭据过期。'
        Write-Host '提交已经安全存在本地，修好网络后再双击一次本脚本就会补推上去。'
        exit 1
    }
}

Write-Host ''
Write-Host '完成！打开 https://github.com/sadefg4252/AI-Coding 就能看到。'