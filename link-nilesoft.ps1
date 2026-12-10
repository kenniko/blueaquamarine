#Requires -RunAsAdministrator
$repoNs = Join-Path $PSScriptRoot "nilesoft-shell"
$progNs = "C:\Program Files\Nilesoft Shell"

if (-not (Test-Path $progNs)) {
    Write-Host "== Installing Nilesoft Shell =="
    winget install --id Nilesoft.Shell -e --accept-package-agreements --accept-source-agreements
}

if (-not (Test-Path $progNs)) {
    Write-Error "Nilesoft Shell directory not found at $progNs"
    exit 1
}

# Backup & link shell.nss
$targetNss = Join-Path $progNs "shell.nss"
if ((Test-Path $targetNss) -and -not ((Get-Item $targetNss).Attributes -band [IO.FileAttributes]::ReparsePoint)) {
    Move-Item $targetNss "$targetNss.bak" -Force
} elseif (Test-Path $targetNss) {
    Remove-Item $targetNss -Force
}
New-Item -ItemType SymbolicLink -Path $targetNss -Target (Join-Path $repoNs "shell.nss") -Force | Out-Null

# Backup & link imports folder
$srcImports = Join-Path $repoNs "imports"
if (Test-Path $srcImports) {
    $targetImports = Join-Path $progNs "imports"
    if ((Test-Path $targetImports) -and -not ((Get-Item $targetImports).Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        Rename-Item $targetImports "imports.bak" -Force
    } elseif (Test-Path $targetImports) {
        Remove-Item $targetImports -Recurse -Force
    }
    New-Item -ItemType SymbolicLink -Path $targetImports -Target $srcImports -Force | Out-Null
}

& "$progNs\shell.exe" -restart
Write-Host "+ Nilesoft Shell linked and restarted!"