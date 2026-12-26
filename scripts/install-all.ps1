# scripts/install-all.ps1 — Interaktiver Push-Helfer für Xiaomi 17 Ultra (nezha)
# Führt KEINE Änderungen ohne Bestätigung auf dem Gerät aus.

param(
    [ValidateSet("status","push-scripts","doctor")]
    [string]$Mode = "status"
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot

Write-Host "=== nezha Setup-Helfer ($Mode) ===" -ForegroundColor Cyan
adb devices -l

switch ($Mode) {
    "status" {
        adb shell "getprop ro.product.device; getprop ro.boot.slot_suffix; uname -r"
    }
    "push-scripts" {
        $confirm = Read-Host "Scripts nach /data/local/tmp/nezha-toolkit/ kopieren? (j/n)"
        if ($confirm -ne "j") { Write-Host "Abgebrochen."; exit 0 }
        adb shell "mkdir -p /data/local/tmp/nezha-toolkit"
        foreach ($dir in @("ram","battery","display","network","privacy","rom","scripts")) {
            $full = Join-Path $RepoRoot $dir
            if (Test-Path $full) {
                adb push $full /data/local/tmp/nezha-toolkit/
            }
        }
        Write-Host "[OK] Scripts kopiert (nichts ausgeführt)." -ForegroundColor Green
    }
    "doctor" {
        adb shell "sh /data/local/tmp/nezha-toolkit/scripts/doctor.sh"
    }
}
