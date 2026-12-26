# sync.ps1（原 一键同步.ps1）
# 用法：把今天的代码放进「收件箱」文件夹，然后双击 tools/一键同步.bat。
# 它会：自动分类 -> 改名 -> git 提交 -> git 推送。
param(
    [string]$Message = "",
    [switch]$DryRun
)
$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
Set-Location $repo

# ========== 分类规则：对应 B 站黑马 Python 教程（BV1qW4y1a7fU）章节；从上往下先匹配先赢 ==========
$Rules = @(
    @{ Keywords = @('PySpark', 'flatMap', 'reduceByKey', 'distinct', 'sortBy', '数据计算', '数据输出', 'map方法', 'filter方法'); Folder = '第三阶段-PySpark实战' },
    @{ Keywords = @('闭包', '装饰器', '设计模式', '多线程', 'Socket', '正则', '递归'); Folder = '第三阶段-进阶专题' },
    @{ Keywords = @('面向对象', '类的', 'class', '继承', '封装', '多态', '魔术方法', '构造方法', '初识对象', '类和对象', '父类', '类型注解', 'Union'); Folder = '第二阶段-第01章-面向对象' },
    @{ Keywords = @('SQL', 'MySQL', '数据库'); Folder = '第二阶段-第02章-SQL与数据库' },
    @{ Keywords = @('疫情地图', '地图'); Folder = '第一阶段-第11章-地图案例' },
    @{ Keywords = @('柱状图', 'GDP'); Folder = '第一阶段-第12章-柱状图案例' },
    @{ Keywords = @('可视化', '折线图', 'pyecharts', 'JSON'); Folder = '第一阶段-第10章-数据可视化' },
    @{ Keywords = @('lambda', '匿名函数', '多返回值', '多种参数', '作为参数'); Folder = '第一阶段-第07章-函数进阶' },
    @{ Keywords = @('异常', '模块', 'pip', '自定义包', '第三方包', 'Python包'); Folder = '第一阶段-第09章-异常与模块' },
    @{ Keywords = @('open(', 'read(', 'write(', '读取', '写出', '追加', '文件编码', '文件操作'); Folder = '第一阶段-第08章-文件操作' },
    @{ Keywords = @('列表', '元组', '集合', '字典', '容器', '切片', '字符串的定义', '字符串的课后练习', '大小比较'); Folder = '第一阶段-第06章-数据容器' },
    @{ Keywords = @('函数', '参数', '返回值'); Folder = '第一阶段-第05章-函数' },
    @{ Keywords = @('循环', 'while', 'for', 'range', 'break', 'continue', '乘法表'); Folder = '第一阶段-第04章-循环' },
    @{ Keywords = @('判断', '布尔', '比较', 'if', 'elif'); Folder = '第一阶段-第03章-判断语句' },
    @{ Keywords = @('字面量', '注释', '变量', '数据类型', '转换', '标识符', '运算符', '字符串', '格式化', '拼接', '输入', 'input'); Folder = '第一阶段-第02章-变量类型与字符串' },
    @{ Keywords = @('导学', 'HelloWorld', '第一个程序', '解释器', 'PyCharm', '环境安装', '初识Python', '编程语言', 'Python程序', '回顾'); Folder = '第一阶段-第01章-初识Python' }
)
$DefaultFolder = '学习日常'
$Inbox = Join-Path $repo '收件箱'

function Get-Category([string]$text) {
    foreach ($r in $Rules) {
        foreach ($k in $r.Keywords) {
            if ($k -match '^[A-Za-z]+$') {
                # 纯英文关键词用单词边界匹配，避免 format 里的 for、elif 里的 if 这类子串误判
                if ($text -match ('(?<![A-Za-z])' + $k + '(?![A-Za-z])')) { return $r.Folder }
            } elseif ($text.Contains($k)) {
                return $r.Folder
            }
        }
    }
    return $DefaultFolder
}

# ========== day 编号：只计学习日，子号按写入时间排序 ==========
# 规则（2026-12-26 改）：新学习日的基数 = 仓库里已有最大基数 + 1，没学的日子不占号；
# 仓库里该日期已有归档时基数听仓库的（旧规则按日历锚点 2026-11-27 = day1 推算，会把没学的日子计进去，已废弃）
$existing = @{}   # 日期 -> @(基数, 子号) 列表
Get-ChildItem -Path $repo -Recurse -Filter 'day*.py' -File -ErrorAction SilentlyContinue | ForEach-Object {
    if ($_.Name -match '^day(\d+)(?:-(\d+))?_(\d{4}-\d{2}-\d{2})(?:_|\.py$)') {
        $d = $Matches[3]
        if (-not $existing.ContainsKey($d)) { $existing[$d] = @() }
        $suf = 0
        if ($Matches[2]) { $suf = [int]$Matches[2] }
        $existing[$d] += ,@([int]$Matches[1], $suf)
    }
}

# ========== 1) 收件箱里的新文件：分类、改名、移走 ==========
$moved = @()
if (Test-Path $Inbox) {
    $files = Get-ChildItem -Path $Inbox -File |
        Where-Object { $_.Extension -eq '.py' } |
        Sort-Object LastWriteTime
    $runBase = @{}    # 本次运行里每个日期已定的基数（同一天共用一个基数）
    $newCount = @{}   # 日期 -> 基数 -> 本次已命名的新文件数
    foreach ($f in $files) {
        $text = $f.Name
        if ($f.Extension -eq '.py') {
            $text += "`n" + (Get-Content -Path $f.FullName -Raw -Encoding UTF8)
        }
        $cat = Get-Category $text
        $d = $f.LastWriteTime.ToString('yyyy-MM-dd')
        # 预设归档名（newfile 工具创建的）：不撞号就保留原名，不再二次改名
        if ($f.Name -match '^day\d+(?:-\d+)?_\d{4}-\d{2}-\d{2}(?:_|\.py$)' -and
            -not (Test-Path -LiteralPath (Join-Path (Join-Path $repo $cat) $f.Name))) {
            $newName = $f.Name
        } else {
            # 文件内注释里的 day 编号优先（如 # day 12-1）
            $base = 0; $labelSuf = -1
            if ($text -match '(?i)\bday\s*(\d+)(?:\s*[-_]\s*(\d+))?') {
                $base = [int]$Matches[1]
                if ($Matches[2]) { $labelSuf = [int]$Matches[2] }
            }
            $dayList = if ($existing.ContainsKey($d)) { $existing[$d] } else { @() }
            if ($runBase.ContainsKey($d)) {
                $base = $runBase[$d]
            } elseif ($base -eq 0) {
                $maxBaseInDay = 0
                foreach ($e in $dayList) { if ($e[0] -gt $maxBaseInDay) { $maxBaseInDay = $e[0] } }
                if ($maxBaseInDay -gt 0) { $base = $maxBaseInDay }
                else {
                    # 新学习日：只计学习日——基数 = 全仓库最大基数 + 1，没学的日子不占号
                    $maxBaseAll = 0
                    foreach ($k in $existing.Keys) { foreach ($e in $existing[$k]) { if ($e[0] -gt $maxBaseAll) { $maxBaseAll = $e[0] } } }
                    $base = $maxBaseAll + 1
                }
            }
            $runBase[$d] = $base
            if (-not $newCount.ContainsKey($d)) { $newCount[$d] = @{} }
            if (-not $newCount[$d].ContainsKey($base)) { $newCount[$d][$base] = 0 }
            # 子号：仓库里同基数已有几个 + 本次同基数已排几个；注释里写了子号且更大时听注释的
            $suf = @($dayList | Where-Object { $_[0] -eq $base }).Count + $newCount[$d][$base]
            if ($labelSuf -ge 0 -and $labelSuf -gt $suf) { $suf = $labelSuf }
            while ($dayList | Where-Object { $_[0] -eq $base -and $_[1] -eq $suf }) { $suf++ }
            $newCount[$d][$base]++
            $dayPart = 'day{0:d2}' -f $base
            if ($suf -gt 0) { $dayPart += "-$suf" }
            $newName = "${dayPart}_${d}_" + $f.Name
        }
        $destDir = Join-Path $repo $cat
        $dest = Join-Path $destDir $newName
        $moved += "$cat/$newName"
        if (-not $DryRun) {
            New-Item -ItemType Directory -Force -Path $destDir | Out-Null
            Move-Item -LiteralPath $f.FullName -Destination $dest
        }
        Write-Host "  [分类] $($f.Name)  ->  $cat/$newName"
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
