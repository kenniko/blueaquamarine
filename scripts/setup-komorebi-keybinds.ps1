# Keybind komorebi gaya Caelestia/Hyprland pakai tombol WIN
# Mode whkd (default) : powershell -ExecutionPolicy Bypass -File .\setup-komorebi-keybinds.ps1
# Mode AutoHotkey     : powershell -ExecutionPolicy Bypass -File .\setup-komorebi-keybinds.ps1 -Mode ahk
param(
    [ValidateSet("whkd", "ahk")]
    [string]$Mode = "whkd"
)

$cfg     = Join-Path $env:USERPROFILE ".config\whkdrc"
$ahkPath = Join-Path $env:USERPROFILE ".config\app-keybinds.ahk"

if ($Mode -eq "whkd") {
    $marker = "# --- Komorebi keybinds ---"

    if (-not (Test-Path $cfg)) {
        New-Item -ItemType Directory -Force -Path (Split-Path $cfg) | Out-Null
        Set-Content -Path $cfg -Value ".shell powershell`r`n" -Encoding UTF8
    }
    Copy-Item $cfg "$cfg.bak" -Force

    # Buang blok lama supaya tidak dobel
    $old = Get-Content $cfg | Where-Object {
        $_ -ne $marker -and
        $_ -notmatch '^\s*win\b.*:\s*komorebic\s+(focus-workspace|move-to-workspace|close|toggle-monocle|toggle-float)'
    }
    Set-Content -Path $cfg -Value $old -Encoding UTF8

    $new = @("", $marker)
    foreach ($i in 1..9) { $new += ('win + {0} : komorebic focus-workspace {1}' -f $i, ($i - 1)) }
    foreach ($i in 1..9) { $new += ('win + alt + {0} : komorebic move-to-workspace {1}' -f $i, ($i - 1)) }
    $new += "win + q : komorebic close"
    $new += "win + f : komorebic toggle-monocle"
    $new += "win + v : komorebic toggle-float"
    Add-Content -Path $cfg -Value $new -Encoding UTF8
    Write-Host "Keybind ditambahkan ke $cfg"

    Stop-Process -Name whkd -Force -ErrorAction SilentlyContinue
    Start-Sleep -Milliseconds 500
    Start-Process whkd -WindowStyle Hidden
    Write-Host "whkd di-reload. Selesai."
}
else {
    $marker = "; --- Komorebi keybinds ---"

    if (-not (Test-Path $ahkPath)) {
        Write-Host "File $ahkPath belum ada. Jalankan dulu:"
        Write-Host "  .\setup-win-keybinds.ps1 -Mode ahk"
        exit 1
    }
    Copy-Item $ahkPath "$ahkPath.bak" -Force

    # Buang blok lama dan baris #q manual
    $old = Get-Content $ahkPath | Where-Object {
        $_ -ne $marker -and $_ -notmatch 'komorebic' -and $_ -notmatch '^#q::'
    }
    Set-Content -Path $ahkPath -Value $old -Encoding UTF8

    $new = @("", $marker)
    foreach ($i in 1..9) { $new += ('#{0}::Run "komorebic focus-workspace {1}", , "Hide"' -f $i, ($i - 1)) }
    foreach ($i in 1..9) { $new += ('#!{0}::Run "komorebic move-to-workspace {1}", , "Hide"' -f $i, ($i - 1)) }
    $new += '#q::Run "komorebic close", , "Hide"'
    $new += '#f::Run "komorebic toggle-monocle", , "Hide"'
    $new += '#v::Run "komorebic toggle-float", , "Hide"'
    Add-Content -Path $ahkPath -Value $new -Encoding UTF8
    Write-Host "Keybind ditambahkan ke $ahkPath"

    Get-Process | Where-Object { $_.ProcessName -like "AutoHotkey*" } | Stop-Process -Force -ErrorAction SilentlyContinue
    Start-Process $ahkPath
    Write-Host "AutoHotkey di-reload. Selesai."
}
