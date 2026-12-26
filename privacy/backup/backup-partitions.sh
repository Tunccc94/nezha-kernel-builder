#!/system/bin/sh
# privacy/backup/backup-partitions.sh — Partition-Backup vor jedem Flash
# Sichert boot, init_boot, dtbo, vendor_boot des aktiven Slots nach /data/local/tmp/nezha-backups/
# NICHT ohne Bestätigung auf dem Gerät ausführen.

set -eu

SLOT="$(getprop ro.boot.slot_suffix 2>/dev/null || true)"
case "$SLOT" in
  _a|_b) ;;
  *)
    echo "[FEHLER] Aktiver Slot unbekannt oder ungueltig; Backup abgebrochen." >&2
    exit 1
    ;;
esac
TS="$(date -u +%Y%m%d-%H%M)"
OUT="/data/local/tmp/nezha-backups/${TS}"

if [ "$(id -u)" -ne 0 ]; then
  echo "[FEHLER] Root-Rechte (su) erforderlich." >&2
  exit 1
fi

mkdir -p "$OUT"
echo "[INFO] Sichere Slot $SLOT nach $OUT ..."

for PART in boot init_boot dtbo vendor_boot; do
  DEV="/dev/block/by-name/${PART}${SLOT}"
  if [ -e "$DEV" ]; then
    echo "  -> ${PART}${SLOT}.img"
    dd if="$DEV" of="$OUT/${PART}${SLOT}.img" bs=4M status=none
  else
    echo "  [SKIP] $DEV nicht gefunden"
  fi
done

[ -s "$OUT/boot${SLOT}.img" ] || {
  echo "[FEHLER] boot-Backup fehlt oder ist leer; Backup abgebrochen." >&2
  exit 1
}

echo "[OK] Backup abgeschlossen: $OUT"
ls -lh "$OUT"
