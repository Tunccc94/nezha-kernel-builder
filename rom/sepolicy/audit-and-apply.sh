#!/system/bin/sh
# J4: Erst AVC-Audit sammeln, dann gezielte Regeln via supolicy/magiskpolicy anwenden
set -eu

AUDIT_LOG="/data/local/tmp/nezha-avc-audit.log"
dmesg | grep -i "avc: denied" > "$AUDIT_LOG" 2>/dev/null || true
echo "[INFO] AVC-Audit gespeichert unter: $AUDIT_LOG ($(wc -l < "$AUDIT_LOG") Einträge)"

if command -v magiskpolicy >/dev/null 2>&1; then
  magiskpolicy --live "allow su sysfs_batteryinfo file { read write open getattr }"
  magiskpolicy --live "allow init sysfs_zram file { read write open getattr }"
  echo "[OK] Gezielte SEPolicy-Regeln live über magiskpolicy geladen."
else
  echo "[WARN] magiskpolicy nicht gefunden — bitte auf dem Gerät mit Magisk-Root ausführen."
fi
