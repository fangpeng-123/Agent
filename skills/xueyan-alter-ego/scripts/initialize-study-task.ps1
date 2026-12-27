[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateNotNullOrEmpty()]
    [string] $TaskPath,

    [string] $RequirementsSource
)

$ErrorActionPreference = 'Stop'
if (-not [System.IO.Path]::IsPathFullyQualified($TaskPath)) {
    throw 'TaskPath 必须是完整的任务目录路径。'
}

$studyRoot = [System.IO.Path]::GetFullPath($TaskPath)
$studyMiddle = Join-Path $studyRoot '中间文件'
# 已有任务优先沿用原资料目录，避免在同一任务中创建两个资料入口。
$researchDirectory = Join-Path $studyMiddle '调研资料'
$previousDirectory = Join-Path $studyMiddle '参考资料'
if ((Test-Path -LiteralPath $previousDirectory -PathType Container) -and -not (Test-Path -LiteralPath $researchDirectory)) {
    $researchDirectory = $previousDirectory
}
$directories = @(
    $studyRoot
    (Join-Path $studyRoot 'PPT格式参考')
    $studyMiddle
    $researchDirectory
    (Join-Path $studyMiddle '分析报告')
    (Join-Path $studyMiddle 'PPT')
    (Join-Path $studyMiddle 'PPT/附件')
    (Join-Path $studyMiddle '历史版本')
    (Join-Path $studyMiddle '图片')
    (Join-Path $studyRoot '成品')
)
$requirementsTarget = Join-Path $studyRoot '学研要求.txt'
$records = @('共识.txt', 'PPT纲领.txt', '每页内容说明.txt') | ForEach-Object {
    Join-Path $studyMiddle $_
}
if ($RequirementsSource) {
    $requirementsInput = [System.IO.Path]::GetFullPath($RequirementsSource)
} else {
    $requirementsInput = Join-Path (Split-Path -Parent $PSScriptRoot) 'assets\学研要求模板.txt'
}

foreach ($directory in $directories) {
    if (Test-Path -LiteralPath $directory -PathType Leaf) {
        throw "文件占用了目录位置 $directory"
    }
}
foreach ($file in @($requirementsTarget) + $records) {
    if (Test-Path -LiteralPath $file -PathType Container) {
        throw "目录占用了文件位置 $file"
    }
}
if (-not (Test-Path -LiteralPath $requirementsInput -PathType Leaf)) {
    throw "找不到学研要求来源 $requirementsInput"
}

foreach ($directory in $directories) {
    [System.IO.Directory]::CreateDirectory($directory) | Out-Null
}

$createdFiles = [System.Collections.Generic.List[string]]::new()
$preservedFiles = [System.Collections.Generic.List[string]]::new()

if (Test-Path -LiteralPath $requirementsTarget -PathType Leaf) {
    $requirementsDisposition = 'PreservedExisting'
    $preservedFiles.Add($requirementsTarget)
} else {
    [System.IO.File]::Copy($requirementsInput, $requirementsTarget, $false)
    $requirementsDisposition = if ($RequirementsSource) { 'CopiedSource' } else { 'CopiedTemplate' }
    $createdFiles.Add($requirementsTarget)
}
foreach ($file in $records) {
    if (Test-Path -LiteralPath $file -PathType Leaf) {
        $preservedFiles.Add($file)
        continue
    }
    $stream = [System.IO.File]::Open($file, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write)
    $stream.Dispose()
    $createdFiles.Add($file)
}
foreach ($file in @($requirementsTarget) + $records) {
    if (-not (Test-Path -LiteralPath $file -PathType Leaf)) {
        throw "初始化后找不到文件 $file"
    }
}

[pscustomobject] @{
    TaskPath = $studyRoot
    Directories = $directories
    RequirementsPath = $requirementsTarget
    RequirementsDisposition = $requirementsDisposition
    CreatedFiles = $createdFiles.ToArray()
    PreservedFiles = $preservedFiles.ToArray()
} | ConvertTo-Json -Depth 3
