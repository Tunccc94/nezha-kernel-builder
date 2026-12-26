#!/system/bin/sh
# ram/ksm-test.sh — KSM prüfen, aktivieren/deaktivieren & Deduplication messen
# NICHT ohne Bestätigung auf dem Gerät ausführen.

set -eu
KSM="/sys/kernel/mm/ksm"

usage() {
  echo "Verwendung: sh ksm-test.sh <status|enable|disable|measure>"
}

if [ ! -d "$KSM" ]; then
  echo "[INFO] KSM sysfs ($KSM) ist in diesem Kernel nicht vorhanden (CONFIG_KSM=n)."
  echo "       Um KSM zu nutzen, muss CONFIG_KSM=y im Kernel-Build gesetzt werden."
  exit 0
fi

cmd_status() {
  echo "=== KSM Status ==="
  for f in run pages_to_scan sleep_millisecs pages_shared pages_sharing pages_unshared pages_volatile; do
    [ -r "$KSM/$f" ] && echo "$f: $(cat "$KSM/$f")"
  done
}

case "${1:-status}" in
  status)
    cmd_status
    ;;
  enable)
    echo 100 > "$KSM/pages_to_scan"
    echo 50  > "$KSM/sleep_millisecs"
    echo 1   > "$KSM/run"
    echo "[OK] KSM aktiviert."
    cmd_status
    ;;
  disable)
    echo 0 > "$KSM/run"
    echo 2 > "$KSM/run" # unmerge shared pages
    echo "[OK] KSM deaktiviert & Seiten freigegeben (Rollback)."
    cmd_status
    ;;
  measure)
    echo "Vorher:"
    cmd_status
    echo "Warte 15 Sekunden..."
    sleep 15
    echo "Nachher:"
    cmd_status
    ;;
  *)
    usage
    exit 1
    ;;
esac
