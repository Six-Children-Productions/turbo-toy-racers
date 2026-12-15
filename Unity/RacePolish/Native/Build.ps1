# Run with PowerShell 7. Builds only the x64 plugin, without opening Unity.
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$tools = [Environment]::GetFolderPath('ProgramFilesX86')
$vswhere = Join-Path $tools 'Microsoft Visual Studio\Installer\vswhere.exe'
$vs = & $vswhere -latest -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
if (!$vs) { throw 'Could not locate the MSVC x64 build tools.' }
$version = (Get-Content -LiteralPath "$vs\VC\Auxiliary\Build\Microsoft.VCToolsVersion.default.txt" -Raw).Trim()
$vc = "$vs\VC\Tools\MSVC\$version"
$bin = "$vc\bin\Hostx64\x64"
$sdk = Join-Path $tools 'Windows Kits\10'
$kit = Get-ChildItem -LiteralPath "$sdk\Lib" -Directory |
    Where-Object { $_.Name -match '^10\.0\.\d+\.\d+$' -and (Test-Path -LiteralPath "$($_.FullName)\um\x64\dcomp.lib") } |
    Sort-Object { [version]$_.Name } -Descending | Select-Object -First 1 -ExpandProperty Name
if (!$kit) { throw 'Windows SDK with DirectComposition support required.' }
$include = "$sdk\Include\$kit"
$lib = "$sdk\Lib\$kit"
$folder = Join-Path $PSScriptRoot 'Build'
if (!(Test-Path -LiteralPath $folder)) {
    $null = New-Item -ItemType Directory -Path $folder
    '*' | Out-File -LiteralPath "$folder\.gitignore" -NoClobber -Encoding ascii
}
$directory = Get-Item -LiteralPath $folder -Force
if (!$directory.PSIsContainer -or ($directory.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
    throw 'Unexpected plugin output directory.'
}
$plugin = "$folder\TTRRaceTire.dll"
$compile = @('/nologo','/O2','/MT','/std:c++17','/EHsc','/W4','/WX','/LD','/X','/Brepro',
    "/I$vc\include","/I$include\shared","/I$include\um","/I$include\ucrt","/I$include\winrt",
    "/Fo$folder\RaceTire.obj","/Fe$plugin","$PSScriptRoot\RaceTire.cpp",
    '/link','/MACHINE:X64','/INCREMENTAL:NO','/OPT:REF','/OPT:ICF','/Brepro',
    "/LIBPATH:$vc\lib\x64","/LIBPATH:$lib\um\x64","/LIBPATH:$lib\ucrt\x64",
    "/IMPLIB:$folder\TTRRaceTire.lib",'user32.lib','d3d11.lib','dcomp.lib')
& "$bin\cl.exe" @compile
if ($LASTEXITCODE) { throw 'Native build failed.' }
$inspection = & "$bin\dumpbin.exe" /nologo /dependents /exports /headers $plugin
$summary = $inspection -join [Environment]::NewLine
if ($LASTEXITCODE -or $summary -notmatch '8664 machine' -or
    $summary -notmatch '\bTTRShowTire\b' -or $summary -notmatch '\bTTRHideTire\b' -or
    $summary -notmatch '\bTTRSetProgress\b' -or
    $summary -match '(?i)(msvcp|vcruntime|ucrtbase|api-ms-win-crt-)[\w.-]*\.dll') {
    throw 'Check the plugin architecture, exports and CRT dependencies.'
}
$inspection | Where-Object { $_ -match '^\s+[\w.-]+\.dll$|8664 machine|TTR(ShowTire|HideTire|SetProgress)' }
Get-FileHash -LiteralPath $plugin -Algorithm SHA256
