#!/system/bin/sh
# battery/health.sh — Akku-Gesundheit & Deep-Sleep-Analyse loggen

set -eu

LOG_DIR="/data/local/tmp/nezha-battery-logs"
LOG_FILE="$LOG_DIR/battery-health.csv"
mkdir -p "$LOG_DIR"
[ -f "$LOG_FILE" ] || echo "timestamp,capacity_pct,cycle_count,charge_full_uah,charge_full_design_uah,temp_tenth_c,wear_pct" > "$LOG_FILE"

BAT="/sys/class/power_supply/battery"

cmd_sample() {
  TS="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  CAP="$(cat "$BAT/capacity" 2>/dev/null || echo 0)"
  CYC="$(cat "$BAT/cycle_count" 2>/dev/null || echo 0)"
  FULL="$(cat "$BAT/charge_full" 2>/dev/null || echo 0)"
  DESIGN="$(cat "$BAT/charge_full_design" 2>/dev/null || echo 0)"
  TEMP="$(cat "$BAT/temp" 2>/dev/null || echo 0)"
  if [ "$DESIGN" -gt 0 ] 2>/dev/null; then
    WEAR=$(( 100 - (FULL * 100 / DESIGN) ))
  else
    WEAR="n/a"
  fi
  echo "${TS},${CAP},${CYC},${FULL},${DESIGN},${TEMP},${WEAR}" >> "$LOG_FILE"
  echo "[OK] Akku-Sample: Cap=${CAP}%, Zyklen=${CYC}, Full=${FULL}/${DESIGN} uAh, Wear=${WEAR}%, Temp=${TEMP}/10°C"
}

cmd_wakelocks() {
  echo "=== Top Wakelocks (dumpsys batterystats) ==="
  dumpsys batterystats 2>/dev/null | grep -E "Wake lock|Kernel Wake lock" | head -n 25 || echo "[INFO] Keine Daten."
}

case "${1:-sample}" in
  sample)    cmd_sample ;;
  wakelocks) cmd_wakelocks ;;
  report)    tail -n 20 "$LOG_FILE" ;;
  *) echo "Verwendung: sh health.sh <sample|wakelocks|report>"; exit 1 ;;
esac
