#!/system/bin/sh
# scripts/doctor.sh — Master-Health-Check für Xiaomi 17 Ultra (nezha)
# Rein lesend — verändert nichts am Gerät.

echo "=== nezha System Doctor ==="
echo "[DEVICE] $(getprop ro.product.device) | Slot: $(getprop ro.boot.slot_suffix)"
echo "[KERNEL] $(uname -r)"
echo "[ROM]    $(getprop ro.lineage.version 2>/dev/null || getprop ro.build.display.id)"

if command -v su >/dev/null 2>&1; then
  echo "[OK]   Root/su binary gefunden"
else
  echo "[WARN] Kein Root/su aktiv (warte auf KernelSU-Next Flash)"
fi

if [ -d /sys/block/zram0 ]; then
  echo "[OK]   ZRAM aktiv ($(cat /sys/block/zram0/disksize 2>/dev/null || echo 0) Bytes, Algo: $(cat /sys/block/zram0/comp_algorithm 2>/dev/null))"
else
  echo "[WARN] ZRAM sysfs nicht gefunden"
fi

if [ -d /sys/kernel/mm/ksm ]; then
  echo "[OK]   KSM verfügbar (run=$(cat /sys/kernel/mm/ksm/run 2>/dev/null))"
else
  echo "[INFO] KSM nicht im Kernel aktiviert (CONFIG_KSM=n)"
fi

echo "[NET]  ip_forward=$(cat /proc/sys/net/ipv4/ip_forward 2>/dev/null || echo n/a)"
echo "[USB]  sys.usb.config=$(getprop sys.usb.config 2>/dev/null || echo n/a)"
echo "[DISP] peak_refresh_rate=$(settings get system peak_refresh_rate 2>/dev/null || echo n/a)"
echo "[BAT]  capacity=$(cat /sys/class/power_supply/battery/capacity 2>/dev/null || echo n/a)%"
