#!/system/bin/sh
# privacy/usblock.sh — USB-Datenübertragung sperren (nur Laden / Juice-Jacking-Schutz)
# NICHT ohne Bestätigung auf dem Gerät ausführen. Deinstallierbar via "unlock".

set -eu

check_root() {
  [ "$(id -u)" -eq 0 ] || { echo "[FEHLER] Root-Rechte (su) erforderlich." >&2; exit 1; }
}

case "${1:-status}" in
  status)
    echo "sys.usb.config: $(getprop sys.usb.config 2>/dev/null || echo n/a)"
    echo "persist.sys.usb.config: $(getprop persist.sys.usb.config 2>/dev/null || echo n/a)"
    ;;
  lock)
    check_root
    setprop sys.usb.config none
    echo "[OK] USB-Datenmodus gesperrt (nur Laden)."
    ;;
  unlock)
    check_root
    setprop sys.usb.config mtp,adb
    echo "[OK] USB-Datenmodus wieder freigegeben (mtp,adb)."
    ;;
  *)
    echo "Verwendung: sh usblock.sh <status|lock|unlock>"
    exit 1
    ;;
esac
