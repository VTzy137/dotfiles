# Link Windows Terminal settings to windows/terminal/settings.json in the repo.
# Usage: powershell -ExecutionPolicy Bypass -File windows\installTerminal.ps1
# A symlink needs Developer Mode (Settings > System > For developers) or an admin shell;
# without it the file is copied instead, and changes made in Terminal stay out of the repo.
$ErrorActionPreference = 'Stop'
$src = (Resolve-Path (Join-Path $PSScriptRoot 'terminal\settings.json')).Path

# Store / winget install, Preview, or the unpackaged (scoop, zip) install
$dirs = @(
    "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState",
    "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminalPreview_8wekyb3d8bbwe\LocalState",
    "$env:LOCALAPPDATA\Microsoft\Windows Terminal"
) | Where-Object { Test-Path (Join-Path $_ 'settings.json') }
if (-not $dirs) { throw 'Windows Terminal settings folder not found. Open Windows Terminal once, then run this again.' }

foreach ($dir in $dirs) {
    $dest = Join-Path $dir 'settings.json'
    $item = Get-Item $dest -ErrorAction SilentlyContinue
    if ($item -and $item.LinkType -eq 'SymbolicLink' -and $item.Target -eq $src) {
        Write-Host "Already linked: $dest"
        continue
    }
    if ($item) {
        $bak = "$dest.bak.$(Get-Date -Format yyyyMMdd-HHmmss)"
        Move-Item $dest $bak
        Write-Host "Old settings moved to $bak"
    }
    try {
        New-Item -ItemType SymbolicLink -Path $dest -Target $src | Out-Null
        Write-Host "Linked $dest -> $src"
    } catch {
        Copy-Item $src $dest
        Write-Host "Could not make a symlink (turn on Developer Mode for that); copied instead: $dest"
    }
}
