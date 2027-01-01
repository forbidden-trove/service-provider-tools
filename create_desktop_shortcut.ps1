# Creates a Desktop shortcut ("TFT Service Provider Tools.lnk") pointing to the standalone .exe
# if built, or falling back to pythonw.exe + TFT Service Provider Tools.pyw.
$ErrorActionPreference = "Stop"
$projDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$exePath = Join-Path $projDir "dist\TFT-Service-Provider-Tools\TFT-Service-Provider-Tools.exe"
$pyw = Join-Path $projDir ".venv\Scripts\pythonw.exe"
$entry = Join-Path $projDir "TFT Service Provider Tools.pyw"
$icon = Join-Path $projDir "assets\app_icon.ico"
$desktop = [Environment]::GetFolderPath("Desktop")

foreach ($legacy in @("PoE2 TFT Overlay.lnk", "TFT Blacklist Checker.lnk", "Service Provider Tools.lnk")) {
    $oldLnk = Join-Path $desktop $legacy
    if (Test-Path $oldLnk) {
        Remove-Item $oldLnk -Force
        Write-Output "Removed legacy shortcut: $oldLnk"
    }
}

$lnkPath = Join-Path $desktop "TFT Service Provider Tools.lnk"
$wsh = New-Object -ComObject WScript.Shell
$shortcut = $wsh.CreateShortcut($lnkPath)
$shortcut.Description = "Official TFT Service Provider Tools for Path of Exile 2"

if (Test-Path $exePath) {
    $shortcut.TargetPath = $exePath
    $shortcut.Arguments = ""
    $shortcut.WorkingDirectory = Split-Path -Parent $exePath
    $shortcut.IconLocation = $exePath
    Write-Output "Targeting standalone executable: $exePath"
} elseif (Test-Path $pyw) {
    $shortcut.TargetPath = $pyw
    $shortcut.Arguments = "`"$entry`""
    $shortcut.WorkingDirectory = $projDir
    if (Test-Path $icon) {
        $shortcut.IconLocation = $icon
    }
    Write-Output "Targeting pythonw launcher: $entry"
} else {
    throw "Neither standalone .exe nor .venv pythonw.exe was found."
}

$shortcut.Save()
Write-Output "Desktop shortcut created: $lnkPath"
