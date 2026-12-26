#!/system/bin/sh
# display/refreshrate/set-refreshrate.sh — Refresh-Rate umschalten (60 / 120 Hz)
# NICHT ohne Bestätigung auf dem Gerät ausführen. Deinstallierbar via "rollback".

set -eu

BACKUP="/data/local/tmp/nezha-display-backup.env"

check_root() {
  [ "$(id -u)" -eq 0 ] || { echo "[FEHLER] Root-Rechte (su) erforderlich." >&2; exit 1; }
}

case "${1:-status}" in
  status)
    echo "peak_refresh_rate: $(settings get system peak_refresh_rate 2>/dev/null || echo n/a)"
    echo "min_refresh_rate:  $(settings get system min_refresh_rate 2>/dev/null || echo n/a)"
    ;;
  60|120)
    check_root
    if [ ! -f "$BACKUP" ]; then
      {
        echo "ORIG_PEAK=$(settings get system peak_refresh_rate 2>/dev/null || echo 120.0)"
        echo "ORIG_MIN=$(settings get system min_refresh_rate 2>/dev/null || echo 60.0)"
      } > "$BACKUP"
    fi
    HZ="${1}.0"
    settings put system peak_refresh_rate "$HZ"
    settings put system min_refresh_rate "$HZ"
    echo "[OK] Refresh-Rate auf ${1} Hz gesetzt."
    ;;
  auto)
    check_root
    settings put system min_refresh_rate 60.0
    settings put system peak_refresh_rate 120.0
    echo "[OK] Adaptive Refresh-Rate (60–120 Hz) gesetzt."
    ;;
  rollback)
    check_root
    [ -f "$BACKUP" ] || { echo "[FEHLER] Kein Backup gefunden." >&2; exit 1; }
    . "$BACKUP"
    settings put system peak_refresh_rate "${ORIG_PEAK:-120.0}"
    settings put system min_refresh_rate "${ORIG_MIN:-60.0}"
    echo "[OK] Refresh-Rate zurückgesetzt."
    ;;
  *)
    echo "Verwendung: sh set-refreshrate.sh <status|60|120|auto|rollback>"
    exit 1
    ;;
esac
