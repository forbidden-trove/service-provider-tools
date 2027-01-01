# Controlled versioned build script for Official TFT Service Provider Tools
# Produces dist\TFT-Service-Provider-Tools-Setup-v<Version>.exe + dist\SHA256SUMS.txt
param(
    [string]$Version = ""
)

$ErrorActionPreference = "Stop"
$projDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projDir

$py = Join-Path $projDir ".venv\Scripts\python.exe"
if (-not (Test-Path $py)) {
    $py = "python"
}

$codeVersion = (& $py -c "from version import __version__; print(__version__)").Trim()
if ($Version) {
    $cleanArg = $Version.Trim().TrimStart("v", "V")
    if ($cleanArg -ne $codeVersion) {
        throw "Controlled build failed: requested version '$cleanArg' does not match version.py ('$codeVersion')."
    }
} else {
    $Version = $codeVersion
}

Write-Host "[1/5] Generating Windows FileVersion metadata for v$Version..." -ForegroundColor Cyan
& $py "generate_version_info.py" "build/file_version_info.txt" "$Version"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "[2/5] Building TFT-Service-Provider-Tools.exe (Zero OpenCV)..." -ForegroundColor Cyan
& $py -m PyInstaller --clean --noconfirm "TFT-Service-Provider-Tools.spec"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

$distApp = Join-Path $projDir "dist\TFT-Service-Provider-Tools"
Copy-Item (Join-Path $projDir "config.json") -Destination (Join-Path $distApp "config.json") -Force
Copy-Item (Join-Path $projDir "README.md") -Destination (Join-Path $distApp "README.md") -Force
if (Test-Path (Join-Path $projDir "LICENSE")) {
    Copy-Item (Join-Path $projDir "LICENSE") -Destination (Join-Path $distApp "LICENSE") -Force
}

Write-Host "[3/5] Locating Inno Setup 6 compiler (ISCC.exe)..." -ForegroundColor Cyan
$iscc = $null
$cmd = Get-Command iscc -ErrorAction SilentlyContinue
if ($cmd) { $iscc = $cmd.Source }
if (-not $iscc) {
    foreach ($candidate in @(
        "C:\Program Files (x86)\Inno Setup 6\ISCC.exe",
        "C:\Program Files\Inno Setup 6\ISCC.exe",
        "$env:LOCALAPPDATA\Programs\Inno Setup 6\ISCC.exe"
    )) {
        if (Test-Path $candidate) {
            $iscc = $candidate
            break
        }
    }
}
if (-not $iscc) {
    throw "Inno Setup 6 (ISCC.exe) not found! Install via: winget install JRSoftware.InnoSetup"
}

Write-Host "[4/5] Compiling single-file Windows Installer (LZMA2 Ultra)..." -ForegroundColor Cyan
& $iscc "/DMyAppVersion=$Version" "installer.iss"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

$setupExe = Join-Path $projDir "dist\TFT-Service-Provider-Tools-Setup-v$Version.exe"
if (-not (Test-Path $setupExe)) {
    throw "Expected installer not found: $setupExe"
}

Write-Host "[5/5] Generating SHA256SUMS.txt..." -ForegroundColor Cyan
$hash = (Get-FileHash -Path $setupExe -Algorithm SHA256).Hash.ToLower()
$setupName = Split-Path -Leaf $setupExe
$shaFile = Join-Path $projDir "dist\SHA256SUMS.txt"
"$hash  $setupName" | Set-Content -Path $shaFile -Encoding ascii

$sizeMB = [math]::Round((Get-Item $setupExe).Length / 1MB, 1)
Write-Host ""
Write-Host "Build complete!" -ForegroundColor Green
Write-Host "  Version    : v$Version"
Write-Host "  Installer  : $setupExe ($sizeMB MB)"
Write-Host "  SHA-256    : $shaFile"
