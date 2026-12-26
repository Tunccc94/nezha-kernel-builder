<#
.SYNOPSIS
L3: ONE-COMMAND-INSTALL für Xiaomi 17 Ultra (nezha) — Blöcke A–L
Interaktive Kategorie-Auswahl, korrekte Reihenfolge, Zwischen-Checks & Health-Verification.
#>
param(
    [string]$Categories = "",
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot

function Test-AdbDevice {
    $devices = adb devices 2>$null | Select-String "\tdevice$"
    if (-not $devices) {
        Write-Warning "Kein ADB-Gerät im Zustand 'device' gefunden. Bitte USB-Debugging prüfen."
        return $false
    }
    return $true
}

function Invoke-HealthCheck {
    param([string]$BlockName)
    Write-Host "[CHECK] Health-Verification nach Block $BlockName..." -ForegroundColor Cyan
    if ($DryRun) {
        Write-Host "[DRY-RUN] adb shell sh /data/adb/nezha/scripts/doctor.sh" -ForegroundColor DarkGray
        return
    }
    adb shell "sh /data/adb/nezha/scripts/doctor.sh"
}

Write-Host "=== nezha-kernel-builder ONE-COMMAND-INSTALL (Blöcke A-L) ===" -ForegroundColor Green
if (-not $Categories) {
    $Categories = Read-Host "Welche Blöcke installieren? (z.B. 'B,C,E,H,I,J,K' oder 'ALL')"
}

$Selected = if ($Categories -eq "ALL") {
    @("B","C","E","F","G","H","I","J","K","L")
} else {
    $Categories.Split(",") | ForEach-Object { $_.Trim().ToUpper() }
}

if (-not $DryRun -and -not (Test-AdbDevice)) {
    exit 1
}

Write-Host "[1/3] Push Toolkit-Scripts nach /data/adb/nezha ..." -ForegroundColor Yellow
if (-not $DryRun) {
    adb shell "mkdir -p /data/adb/nezha"
    adb push "$RepoRoot\scripts" /data/adb/nezha/
}

$Order = @("B","C","E","F","G","H","I","J","K","L")
foreach ($blk in $Order) {
    if ($Selected -notcontains $blk) { continue }
    Write-Host "`n[BLOCK $blk] Starte Installation..." -ForegroundColor Magenta
    switch ($blk) {
        "B" { if (-not $DryRun) { adb push "$RepoRoot\ram" /data/adb/nezha/; adb shell "su -c 'sh /data/adb/nezha/ram/zram-setup.sh'" } }
        "C" { if (-not $DryRun) { adb push "$RepoRoot\battery" /data/adb/nezha/; adb shell "su -c 'sh /data/adb/nezha/battery/charge-limit.sh 80'" } }
        "E" { if (-not $DryRun) { adb push "$RepoRoot\display" /data/adb/nezha/ } }
        "H" { if (-not $DryRun) { adb push "$RepoRoot\network" /data/adb/nezha/ } }
        "I" { if (-not $DryRun) { adb push "$RepoRoot\privacy" /data/adb/nezha/ } }
        "J" { if (-not $DryRun) { adb push "$RepoRoot\rom" /data/adb/nezha/; adb shell "su -c 'sh /data/adb/nezha/rom/framework/patch-framework.sh apply'" } }
        default { Write-Host "[INFO] Block $blk dokumentiert / manuelle App-Installation." -ForegroundColor Gray }
    }
    Invoke-HealthCheck -BlockName $blk
}

Write-Host "`n[FERTIG] Installation abgeschlossen." -ForegroundColor Green
