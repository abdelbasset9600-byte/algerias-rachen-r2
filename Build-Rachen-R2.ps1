$ErrorActionPreference = 'Stop'
$sourceRoot = $PSScriptRoot
$engineRoot = Join-Path $sourceRoot 'VIctory-Belobug-AMD-a-publier'
$programRoot = Join-Path (Split-Path -Parent $sourceRoot) 'Rachen-R2-v1.0.0-Program'
$targetRoot = Join-Path $env:TEMP 'rachen-r2-build'
if (-not (Test-Path -LiteralPath $engineRoot)) { throw "Engine source not found: $engineRoot" }
New-Item -ItemType Directory -Force -Path $programRoot,$targetRoot | Out-Null
$env:CARGO_TARGET_DIR = $targetRoot
Push-Location -LiteralPath $engineRoot
try {
    & cargo build --locked --release --package rachen-r2
    if ($LASTEXITCODE -ne 0) { throw "cargo build failed with exit code $LASTEXITCODE" }
} finally { Pop-Location }
$core = Join-Path $targetRoot 'release\rachen-r2.exe'
if (-not (Test-Path -LiteralPath $core)) { throw "Build output missing: $core" }
Copy-Item -LiteralPath $core -Destination (Join-Path $programRoot 'RachenCore.exe') -Force
$iconDirectory = Join-Path $sourceRoot 'branding'
& (Join-Path $iconDirectory 'Make-Rachen-Icon.ps1') -OutputDirectory $iconDirectory
if ($LASTEXITCODE -ne 0) { throw 'Logo generation failed.' }
Copy-Item -LiteralPath (Join-Path $iconDirectory 'RachenR2.ico') -Destination (Join-Path $programRoot 'RachenR2.ico') -Force
$vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio\Installer\vswhere.exe'
$candidates = @()
if (Test-Path -LiteralPath $vswhere) {
    $vs = & $vswhere -latest -products '*' -property installationPath
    if ($vs) { $candidates += (Join-Path $vs 'MSBuild\Current\Bin\Roslyn\csc.exe') }
}
$candidates += (Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe')
$candidates += (Join-Path $env:WINDIR 'Microsoft.NET\Framework\v4.0.30319\csc.exe')
$csc = $candidates | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
if (-not $csc) { throw 'C# compiler not found. Install the .NET Framework targeting tools or Visual Studio Build Tools.' }
$launcher = Join-Path $sourceRoot 'launcher\RachenLauncher.cs'
$out = Join-Path $programRoot 'Rachen-R2.exe'
& $csc /nologo /target:winexe /platform:x64 /optimize+ "/out:$out" "/win32icon:$(Join-Path $iconDirectory 'RachenR2.ico')" /reference:System.Windows.Forms.dll /reference:System.Drawing.dll $launcher
if ($LASTEXITCODE -ne 0) { throw "Launcher build failed with exit code $LASTEXITCODE" }
Copy-Item -LiteralPath (Join-Path $sourceRoot 'LICENSE') -Destination (Join-Path $programRoot 'LICENSE') -Force
Copy-Item -LiteralPath (Join-Path $sourceRoot 'NOTICE.md') -Destination (Join-Path $programRoot 'NOTICE.txt') -Force
Copy-Item -LiteralPath (Join-Path $sourceRoot 'launcher\PROGRAM-QUICKSTART-AR.txt') -Destination (Join-Path $programRoot 'README-AR.txt') -Force
Write-Host "Built Rachen R2 to $programRoot"
