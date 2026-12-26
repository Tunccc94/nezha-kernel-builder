#!/system/bin/sh
# ram/lmkd-tuning/apply-lmkd.sh — LMKD-Profil umschalten (resetprop / deinstallierbar)
# NICHT ohne Bestätigung auf dem Gerät ausführen.

set -eu

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
BACKUP_FILE="/data/local/tmp/nezha-ram-backup/lmkd_orig.props"

usage() {
  echo "Verwendung: sh apply-lmkd.sh <aggressive|standard|relaxed|rollback>"
}

if [ "$(id -u)" -ne 0 ]; then
  echo "[FEHLER] Root-Rechte (su) erforderlich." >&2
  exit 1
fi

RESETPROP="$(command -v resetprop || command -v setprop)"

apply_file() {
  FILE="$1"
  [ -f "$FILE" ] || { echo "[FEHLER] Datei nicht gefunden: $FILE" >&2; exit 1; }
  while IFS='=' read -r key val; do
    case "$key" in
      ''|'#'*) continue ;;
    esac
    "$RESETPROP" "$key" "$val"
  done < "$FILE"
  echo "[OK] Profil angewendet aus $FILE"
}

case "${1:-}" in
  aggressive|standard|relaxed)
    mkdir -p "$(dirname "$BACKUP_FILE")"
    if [ ! -f "$BACKUP_FILE" ]; then
      getprop | sed -n 's/^\[\(ro\.lmk\.[^]]*\)\]: \[\(.*\)\]$/\1=\2/p' > "$BACKUP_FILE"
      echo "[OK] Original-LMKD-Props gesichert in $BACKUP_FILE"
    fi
    apply_file "$SCRIPT_DIR/${1}.props"
    ;;
  rollback)
    [ -f "$BACKUP_FILE" ] || { echo "[FEHLER] Kein Backup gefunden: $BACKUP_FILE" >&2; exit 1; }
    apply_file "$BACKUP_FILE"
    echo "[OK] LMKD auf Originalwerte zurückgesetzt."
    ;;
  *)
    usage
    exit 1
    ;;
esac
