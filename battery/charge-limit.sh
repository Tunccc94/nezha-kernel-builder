#!/system/bin/sh
# battery/charge-limit.sh — Lade-Limit (80/85/90%) & Wattage-Limiter
# NICHT ohne Bestätigung auf dem Gerät ausführen. Deinstallierbar via "rollback".

set -eu

BACKUP="/data/local/tmp/nezha-battery-backup.env"

find_nodes() {
  echo "=== Suche charge_control / charging_enabled / input_current_limit ==="
  find /sys/class/power_supply -maxdepth 3 \( -iname "*charge*control*" -o -iname "*charging*enabled*" -o -iname "*current_max*" -o -iname "*input_suspend*" \) 2>/dev/null || true
}

check_root() {
  [ "$(id -u)" -eq 0 ] || { echo "[FEHLER] Root-Rechte (su) erforderlich." >&2; exit 1; }
}

cmd_limit() {
  check_root
  PCT="${1:-80}"
  case "$PCT" in 80|85|90) ;; *) echo "[FEHLER] Erlaubt: 80, 85 oder 90." >&2; exit 1 ;; esac
  if command -v acc >/dev/null 2>&1; then
    echo "[INFO] ACC gefunden — setze Pause-Limit auf ${PCT}% (Resume bei $((PCT - 5))%)."
    acc -s pc="$PCT" rc="$((PCT - 5))"
  else
    echo "[INFO] Kein ACC installiert. Geprüfte sysfs-Knoten:"
    find_nodes
    echo "[HINWEIS] Installiere ACC (Advanced Charging Controller) als KernelSU-Modul für universelles Lade-Limit."
  fi
}

cmd_wattage() {
  check_root
  MODE="${1:-standard}"
  case "$MODE" in
    night)    UA=1500000; LABEL="33W-Profil (Nacht/schonend)" ;;
    standard) UA=3000000; LABEL="67W-Profil (Standard)" ;;
    full)     UA=6000000; LABEL="Full (thermisch geregelt)" ;;
    *) echo "[FEHLER] Profil: night | standard | full" >&2; exit 1 ;;
  esac
  NODE="/sys/class/power_supply/usb/current_max"
  if [ -w "$NODE" ]; then
    [ -f "$BACKUP" ] || echo "ORIG_CURRENT_MAX=$(cat "$NODE")" > "$BACKUP"
    echo "$UA" > "$NODE"
    echo "[OK] $LABEL gesetzt ($UA uA) auf $NODE"
  else
    echo "[INFO] $NODE nicht beschreibbar. Nutze ACC oder LineageOS Charging Control."
  fi
}

cmd_rollback() {
  check_root
  if command -v acc >/dev/null 2>&1; then
    acc -s pc=100 rc=95 2>/dev/null || true
  fi
  if [ -f "$BACKUP" ]; then
    . "$BACKUP"
    NODE="/sys/class/power_supply/usb/current_max"
    [ -n "${ORIG_CURRENT_MAX:-}" ] && [ -w "$NODE" ] && echo "$ORIG_CURRENT_MAX" > "$NODE"
  fi
  echo "[OK] Lade-Limit / Stromlimit zurückgesetzt."
}

case "${1:-scan}" in
  scan)     find_nodes ;;
  limit)    shift; cmd_limit "$@" ;;
  wattage)  shift; cmd_wattage "$@" ;;
  rollback) cmd_rollback ;;
  *) echo "Verwendung: sh charge-limit.sh <scan|limit 80|85|90|wattage night|standard|full|rollback>"; exit 1 ;;
esac
