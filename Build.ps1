$ErrorActionPreference = 'Stop'

$projectDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$frameworkDir = 'C:\Windows\Microsoft.NET\Framework64\v4.0.30319'
$csc = Join-Path $frameworkDir 'csc.exe'
$output = Join-Path $projectDir 'MusicPillWidget.exe'
$sources = Get-ChildItem -Path $projectDir -Filter '*.cs' | ForEach-Object { $_.FullName }

$references = @(
    (Join-Path $frameworkDir 'System.dll'),
    (Join-Path $frameworkDir 'System.Core.dll'),
    (Join-Path $frameworkDir 'System.Web.Extensions.dll'),
    (Join-Path $frameworkDir 'System.Runtime.dll'),
    (Join-Path $frameworkDir 'System.Runtime.InteropServices.WindowsRuntime.dll'),
    (Join-Path $frameworkDir 'System.Xaml.dll'),
    (Join-Path $frameworkDir 'WPF\PresentationCore.dll'),
    (Join-Path $frameworkDir 'WPF\PresentationFramework.dll'),
    (Join-Path $frameworkDir 'WPF\WindowsBase.dll'),
    'C:\Windows\System32\WinMetadata\Windows.Foundation.winmd',
    'C:\Windows\System32\WinMetadata\Windows.Media.winmd',
    'C:\Windows\System32\WinMetadata\Windows.Storage.winmd'
)

$referenceArgs = $references | ForEach-Object { '/r:"' + $_ + '"' }
$sourceArgs = $sources | ForEach-Object { '"' + $_ + '"' }

& $csc /nologo /target:winexe /platform:anycpu /optimize+ `
    /out:"$output" `
    $referenceArgs `
    $sourceArgs

if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}

Write-Host "Built $output"
