#!/system/bin/sh
# L4: Master-Health-Check (nezha) — OK / WARN / FAIL Report mit Fix-Vorschlägen

OK=0; WARN=0; FAIL=0
report() {
  local level="$1" name="$2" msg="$3" fix="$4"
  printf "[%-4s] %-22s: %s\n" "$level" "$name" "$msg"
  [ -n "$fix" ] && echo "       -> Fix: $fix"
  case "$level" in
    OK) OK=$((OK+1)) ;;
    WARN) WARN=$((WARN+1)) ;;
    FAIL) FAIL=$((FAIL+1)) ;;
  esac
}

# 1. Root-Status (Magisk / KernelSU)
if command -v magisk >/dev/null 2>&1; then
  report "OK" "Root (Magisk)" "$(magisk -v 2>/dev/null || echo 'aktiv')" ""
elif command -v ksud >/dev/null 2>&1; then
  report "OK" "Root (KernelSU)" "$(ksud -V 2>/dev/null || echo 'aktiv')" ""
else
  report "FAIL" "Root-Status" "Kein Magisk/KernelSU erkannt" "Magisk über init_boot/boot flashen"
fi

# 2. Kernel-Version
KVER=$(uname -r)
case "$KVER" in
  6.12.*) report "OK" "Kernel-Version" "$KVER" "" ;;
  *) report "WARN" "Kernel-Version" "$KVER (unerwartet)" "Erwartet: 6.12.92-android16-6-*" ;;
esac

# 3. Modul-Magic-Kompatibilität
if [ -d /data/adb/modules ]; then
  MOD_COUNT=$(ls -1 /data/adb/modules 2>/dev/null | wc -l)
  report "OK" "Magisk-Module" "$MOD_COUNT Module installiert" ""
else
  report "WARN" "Magisk-Module" "/data/adb/modules fehlt" "Magisk Manager einmal öffnen"
fi

# 4. SUSFS
if [ -e /sys/fs/susfs ] || dmesg 2>/dev/null | grep -qi susfs; then
  report "OK" "SUSFS" "Aktiv" ""
else
  report "WARN" "SUSFS" "Nicht erkannt (optional bei Magisk + Zygisk)" "Bei Bedarf SUSFS-Kernel/Modul nutzen"
fi

# 5. ZRAM
if grep -q "/dev/block/zram0" /proc/swaps 2>/dev/null; then
  report "OK" "ZRAM" "Aktiv ($(awk '/zram0/{print $3}' /proc/swaps) KB)" ""
else
  report "WARN" "ZRAM" "Inaktiv" "sh ram/zram-setup.sh ausführen"
fi

# 6. Firewall (AFWall+ / iptables)
if iptables -L -n 2>/dev/null | grep -qi "afwall"; then
  report "OK" "Firewall (AFWall+)" "Regeln aktiv" ""
else
  report "WARN" "Firewall (AFWall+)" "Keine AFWall-Chain aktiv" "AFWall+ öffnen und Regeln anwenden"
fi

# 7. Thermal-Profile
THERM=$(cat /sys/class/thermal/thermal_zone0/mode 2>/dev/null || echo "unbekannt")
report "OK" "Thermal-Profile" "Zone0 Mode: $THERM" ""

# 8. Charge-Limit
LIMIT=$(cat /sys/class/power_supply/battery/charge_control_limit 2>/dev/null || echo "n/a")
if [ "$LIMIT" != "n/a" ]; then
  report "OK" "Charge-Limit" "Limit-Wert: $LIMIT" ""
else
  report "WARN" "Charge-Limit" "Sysfs-Node nicht gefunden" "sh battery/charge-limit.sh prüfen"
fi

echo "----------------------------------------"
echo "Gesamt: OK=$OK | WARN=$WARN | FAIL=$FAIL"
