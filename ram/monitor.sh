#!/system/bin/sh
# ram/monitor.sh — RAM-, Swap-, OOM- & LMKD-Monitoring mit wöchentlichem Report
# Deinstallierbar: Logs liegen nur unter /data/local/tmp/nezha-ram-logs/

set -eu

LOG_DIR="/data/local/tmp/nezha-ram-logs"
LOG_FILE="$LOG_DIR/ram-history.csv"
mkdir -p "$LOG_DIR"

if [ ! -f "$LOG_FILE" ]; then
  echo "timestamp,mem_total_kb,mem_available_kb,swap_total_kb,swap_free_kb,oom_kills,lmkd_kills" > "$LOG_FILE"
fi

cmd_sample() {
  TS="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  MEM_TOTAL="$(awk '/MemTotal:/ {print $2}' /proc/meminfo)"
  MEM_AVAIL="$(awk '/MemAvailable:/ {print $2}' /proc/meminfo)"
  SWAP_TOTAL="$(awk '/SwapTotal:/ {print $2}' /proc/meminfo)"
  SWAP_FREE="$(awk '/SwapFree:/ {print $2}' /proc/meminfo)"
  OOM_KILLS="$(awk '/oom_kill/ {print $2}' /proc/vmstat 2>/dev/null || echo 0)"
  LMKD_KILLS="$(logcat -d -t 500 -s lowmemorykiller 2>/dev/null | grep -c 'Kill ' || echo 0)"
  echo "${TS},${MEM_TOTAL},${MEM_AVAIL},${SWAP_TOTAL},${SWAP_FREE},${OOM_KILLS},${LMKD_KILLS}" >> "$LOG_FILE"
  echo "[OK] Sample gespeichert: ${TS} (Avail=${MEM_AVAIL}kB, SwapFree=${SWAP_FREE}kB, OOM=${OOM_KILLS}, LMKD=${LMKD_KILLS})"
}

cmd_report() {
  echo "=== Wöchentlicher RAM/Swap Report ==="
  echo "Log-Datei: $LOG_FILE"
  LINES=$(( $(wc -l < "$LOG_FILE") - 1 ))
  echo "Anzahl Samples: $LINES"
  tail -n 20 "$LOG_FILE"
}

case "${1:-sample}" in
  sample) cmd_sample ;;
  report) cmd_report ;;
  *) echo "Verwendung: sh monitor.sh <sample|report>"; exit 1 ;;
esac
