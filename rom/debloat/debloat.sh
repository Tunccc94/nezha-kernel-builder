#!/system/bin/sh
# rom/debloat/debloat.sh — Sicheres Deaktivieren von LineageOS-Bloat mit Restore-Backup
# NICHT ohne Bestätigung auf dem Gerät ausführen. Deinstallierbar via "restore".

set -eu

BACKUP="/data/local/tmp/nezha-debloat-disabled.txt"

# Nur sichere, nicht systemkritische Pakete (bei Bedarf anpassen)
PACKAGES="
org.lineageos.jelly
org.lineageos.eleven
org.lineageos.etar
org.lineageos.recorder
com.android.dreams.basic
com.android.egg
"

case "${1:-list}" in
  list)
    echo "=== Vorgesehene Debloat-Pakete ==="
    echo "$PACKAGES" | sed '/^$/d'
    ;;
  apply)
    touch "$BACKUP"
    for pkg in $PACKAGES; do
      if pm list packages | grep -q "package:${pkg}$"; then
        pm disable-user --user 0 "$pkg" && echo "$pkg" >> "$BACKUP"
        echo "[DISABLED] $pkg"
      fi
    done
    sort -u "$BACKUP" -o "$BACKUP"
    echo "[OK] Restore-Liste gespeichert in $BACKUP"
    ;;
  restore)
    [ -f "$BACKUP" ] || { echo "[INFO] Kein Backup unter $BACKUP gefunden."; exit 0; }
    while read -r pkg; do
      [ -n "$pkg" ] && pm enable "$pkg" && echo "[RESTORED] $pkg"
    done < "$BACKUP"
    echo "[OK] Alle Pakete wiederhergestellt."
    ;;
  *)
    echo "Verwendung: sh debloat.sh <list|apply|restore>"
    exit 1
    ;;
esac
