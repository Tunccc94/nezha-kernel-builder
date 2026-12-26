#!/system/bin/sh
# ram/zram-setup.sh — ZRAM Setup, Algorithmus-Benchmark & Profil-Umschaltung
# Gerät: Xiaomi 17 Ultra (nezha), Android 16 / LineageOS 24.0 (Kernel 6.12)
# NICHT ohne Bestätigung auf dem Gerät ausführen. Deinstallierbar via "rollback".

set -eu

ZRAM_DEV="/dev/block/zram0"
SYSFS="/sys/block/zram0"
BACKUP_DIR="/data/local/tmp/nezha-ram-backup"

usage() {
  cat <<'EOF'
Verwendung:
  sh zram-setup.sh benchmark
  sh zram-setup.sh apply <50|75|100> <lz4|lz4hc|zstd> <performance|balanced|battery>
  sh zram-setup.sh rollback
  sh zram-setup.sh status
EOF
}

check_root() {
  if [ "$(id -u)" -ne 0 ]; then
    echo "[FEHLER] Root-Rechte (su) erforderlich." >&2
    exit 1
  fi
}

mem_total_kb() {
  awk '/MemTotal:/ {print $2}' /proc/meminfo
}

backup_current() {
  mkdir -p "$BACKUP_DIR"
  if [ ! -f "$BACKUP_DIR/zram_orig.env" ]; then
    {
      echo "ORIG_ALGO=$(cat "$SYSFS/comp_algorithm" 2>/dev/null | sed -n 's/.*\[\([^]]*\)\].*/\1/p')"
      echo "ORIG_DISKSIZE=$(cat "$SYSFS/disksize" 2>/dev/null || echo 0)"
      echo "ORIG_SWAPPINESS=$(cat /proc/sys/vm/swappiness 2>/dev/null || echo 60)"
    } > "$BACKUP_DIR/zram_orig.env"
    echo "[OK] Backup gespeichert in $BACKUP_DIR/zram_orig.env"
  fi
}

cmd_status() {
  echo "=== RAM / ZRAM Status ==="
  echo "MemTotal: $(mem_total_kb) kB"
  echo "Swappiness: $(cat /proc/sys/vm/swappiness 2>/dev/null || echo n/a)"
  if [ -d "$SYSFS" ]; then
    echo "Algorithmus: $(cat "$SYSFS/comp_algorithm" 2>/dev/null || echo n/a)"
    echo "Disksize: $(cat "$SYSFS/disksize" 2>/dev/null || echo 0) Bytes"
    echo "mm_stat: $(cat "$SYSFS/mm_stat" 2>/dev/null || echo n/a)"
  else
    echo "ZRAM sysfs nicht gefunden ($SYSFS)"
  fi
  free -m 2>/dev/null || head -n 5 /proc/meminfo
}

cmd_benchmark() {
  echo "=== ZRAM Algorithmus-Benchmark (auf Gerät ausführen) ==="
  if [ ! -r "$SYSFS/comp_algorithm" ]; then
    echo "[FEHLER] $SYSFS/comp_algorithm nicht lesbar." >&2
    exit 1
  fi
  AVAIL="$(cat "$SYSFS/comp_algorithm" | tr -d '[]')"
  echo "Verfügbare Algorithmen: $AVAIL"
  echo "Hinweis: Ein echter Durchsatz-/Ratio-Benchmark resettet zram0 kurz."
  echo "Empfohlene Testfolge für nezha (16 GB RAM, 6.12 GKI):"
  for algo in lz4 lz4hc zstd; do
    case " $AVAIL " in
      *" $algo "*) echo "  [OK] $algo wird vom Kernel unterstützt" ;;
      *) echo "  [N/A] $algo nicht im Kernel aktiviert" ;;
    esac
  done
}

cmd_apply() {
  check_root
  PCT="${1:-75}"
  ALGO="${2:-lz4}"
  PROFILE="${3:-balanced}"

  case "$PCT" in
    50|75|100) ;;
    *) echo "[FEHLER] Größe muss 50, 75 oder 100 sein." >&2; exit 1 ;;
  esac
  case "$ALGO" in
    lz4|lz4hc|zstd) ;;
    *) echo "[FEHLER] Algorithmus muss lz4, lz4hc oder zstd sein." >&2; exit 1 ;;
  esac
  case "$PROFILE" in
    performance) SWAPPINESS=60 ;;
    balanced)    SWAPPINESS=100 ;;
    battery)     SWAPPINESS=120 ;;
    *) echo "[FEHLER] Profil muss performance, balanced oder battery sein." >&2; exit 1 ;;
  esac

  backup_current

  TOTAL_BYTES=$(( $(mem_total_kb) * 1024 ))
  SIZE_BYTES=$(( TOTAL_BYTES * PCT / 100 ))

  echo "[INFO] Setze ZRAM: ${PCT}% (${SIZE_BYTES} Bytes), Algo=${ALGO}, Profil=${PROFILE} (swappiness=${SWAPPINESS})"
  swapoff "$ZRAM_DEV" 2>/dev/null || true
  echo 1 > "$SYSFS/reset"
  echo "$ALGO" > "$SYSFS/comp_algorithm"
  echo "$SIZE_BYTES" > "$SYSFS/disksize"
  mkswap "$ZRAM_DEV" >/dev/null
  swapon "$ZRAM_DEV" -p 32758
  echo "$SWAPPINESS" > /proc/sys/vm/swappiness
  echo "[OK] ZRAM aktiv."
  cmd_status
}

cmd_rollback() {
  check_root
  if [ ! -f "$BACKUP_DIR/zram_orig.env" ]; then
    echo "[FEHLER] Kein Backup unter $BACKUP_DIR/zram_orig.env gefunden." >&2
    exit 1
  fi
  . "$BACKUP_DIR/zram_orig.env"
  swapoff "$ZRAM_DEV" 2>/dev/null || true
  echo 1 > "$SYSFS/reset"
  [ -n "${ORIG_ALGO:-}" ] && echo "$ORIG_ALGO" > "$SYSFS/comp_algorithm" 2>/dev/null || true
  [ "${ORIG_DISKSIZE:-0}" -gt 0 ] && echo "$ORIG_DISKSIZE" > "$SYSFS/disksize" 2>/dev/null || true
  if [ "${ORIG_DISKSIZE:-0}" -gt 0 ]; then
    mkswap "$ZRAM_DEV" >/dev/null 2>&1 || true
    swapon "$ZRAM_DEV" 2>/dev/null || true
  fi
  echo "${ORIG_SWAPPINESS:-60}" > /proc/sys/vm/swappiness 2>/dev/null || true
  echo "[OK] ZRAM auf Originalwerte zurückgesetzt."
}

case "${1:-status}" in
  status)    cmd_status ;;
  benchmark) cmd_benchmark ;;
  apply)     shift; cmd_apply "$@" ;;
  rollback)  cmd_rollback ;;
  *)         usage; exit 1 ;;
esac
