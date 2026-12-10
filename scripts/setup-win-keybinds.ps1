# Keybind buka aplikasi pakai tombol WIN (gaya Caelestia)
# Mode whkd (default) : powershell -ExecutionPolicy Bypass -File .\setup-win-keybinds.ps1
# Mode AutoHotkey     : powershell -ExecutionPolicy Bypass -File .\setup-win-keybinds.ps1 -Mode ahk
param(
    [ValidateSet("whkd", "ahk")]
    [string]$Mode = "whkd"
)

$cfg = Join-Path $env:USERPROFILE ".config\whkdrc"
$marker = "# --- App launcher (caelestia style) ---"

# Hapus blok app launcher lama (versi alt) dari whkdrc
function Remove-OldBlock {
    if (-not (Test-Path $cfg)) { return }
    Copy-Item $cfg "$cfg.bak" -Force
    $lines = Get-Content $cfg
    $out = @()
    $inBlock = $false
    foreach ($l in $lines) {
        if ($l -eq $marker) { $inBlock = $true; continue }
        if ($inBlock -and $l -match '^\s*(alt|win)\b.*:\s*start\b') { continue }
        if ($inBlock -and $l.Trim() -eq "") { continue }
        $inBlock = $false
        $out += $l
    }
    Set-Content -Path $cfg -Value $out -Encoding UTF8
}

if ($Mode -eq "whkd") {
    New-Item -ItemType Directory -Force -Path (Split-Path $cfg) | Out-Null
    if (-not (Test-Path $cfg)) {
        Set-Content -Path $cfg -Value ".shell powershell`r`n" -Encoding UTF8
    }
    Remove-OldBlock

    $block = @"

$marker
win + t : start wt
win + w : start chrome
win + shift + w : start chrome --incognito
win + c : start code
win + e : start explorer
"@
    Add-Content -Path $cfg -Value $block -Encoding UTF8
    Write-Host "Keybind Win ditambahkan ke $cfg"

    Stop-Process -Name whkd -Force -ErrorAction SilentlyContinue
    Start-Sleep -Milliseconds 500
    Start-Process whkd -WindowStyle Hidden
    Write-Host "whkd di-reload. Selesai."
}
else {
    # Mode AutoHotkey v2
    Remove-OldBlock   # buang versi alt supaya tidak dobel

    $ahkExe = Get-Command AutoHotkey64.exe, AutoHotkey.exe -ErrorAction SilentlyContinue | Select-Object -First 1
    if (-not $ahkExe) {
        Write-Host "AutoHotkey belum terpasang, install via winget..."
        winget install --id AutoHotkey.AutoHotkey -e --accept-source-agreements --accept-package-agreements
        $ahkExe = Get-Command AutoHotkey64.exe, AutoHotkey.exe -ErrorAction SilentlyContinue | Select-Object -First 1
        if (-not $ahkExe) {
            $guess = "$env:LOCALAPPDATA\Programs\AutoHotkey\v2\AutoHotkey64.exe"
            if (Test-Path $guess) { $ahkExe = [pscustomobject]@{ Source = $guess } }
        }
    }

    $script = @'
#Requires AutoHotkey v2.0
#SingleInstance Force

#t::Run "wt"
#w::Run "chrome"
#+w::Run "chrome --incognito"
#c::Run "code"
#e::Run "explorer"
'@
    $ahkPath = Join-Path $env:USERPROFILE ".config\app-keybinds.ahk"
    Set-Content -Path $ahkPath -Value $script -Encoding UTF8

    # Autostart saat login
    $startup = [Environment]::GetFolderPath("Startup")
    $lnk = Join-Path $startup "app-keybinds.lnk"
    $ws = New-Object -ComObject WScript.Shell
    $sc = $ws.CreateShortcut($lnk)
    $sc.TargetPath = $ahkPath
    $sc.Save()

    Get-Process | Where-Object { $_.ProcessName -like "AutoHotkey*" } | Stop-Process -Force -ErrorAction SilentlyContinue
    Start-Process $ahkPath
    Write-Host "Script AHK dibuat di $ahkPath dan dijalankan. Autostart aktif."
}
