#!/system/bin/sh
# J8: Dual-Apps via Android Work Profile (Island / Shelter Automatisierung)
set -eu

ACTION="${1:-status}"
case "$ACTION" in
  status)
    pm list users
    ;;
  create)
    echo "[INFO] Erstelle Work-Profile für Dual-Apps (alternativ Shelter/Island APK nutzen)..."
    pm create-user --profileOf 0 --managed "NezhaDualApps"
    ;;
  remove)
    USER_ID=$(pm list users | grep "NezhaDualApps" | sed -n 's/.*UserInfo{\([0-9]*\):.*/\1/p')
    if [ -n "$USER_ID" ]; then
      pm remove-user "$USER_ID"
      echo "[OK] Work-Profile $USER_ID entfernt."
    else
      echo "[INFO] Kein NezhaDualApps-Profil gefunden."
    fi
    ;;
  *)
    echo "Usage: $0 {status|create|remove}"
    exit 1
    ;;
esac
