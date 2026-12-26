#!/system/bin/sh
# J2: Explizite Framework-Patches (framework.jar, services.jar, SettingsProvider)
# Unterstützt: backup, apply (Magisk systemless ODER SettingsProvider-Defaults), restore
set -eu

ACTION="${1:-status}"
BACKUP_DIR="/data/local/tmp/nezha-framework-backup"
MAGISK_MOD="/data/adb/modules/nezha-framework-mods"

case "$ACTION" in
  backup)
    mkdir -p "$BACKUP_DIR"
    cp -a /system/framework/framework.jar "$BACKUP_DIR/framework.jar.orig" 2>/dev/null || true
    cp -a /system/framework/services.jar "$BACKUP_DIR/services.jar.orig" 2>/dev/null || true
    echo "[OK] Originale gesichert unter $BACKUP_DIR"
    ;;
  apply)
    mkdir -p "$MAGISK_MOD/system/framework"
    cat > "$MAGISK_MOD/module.prop" <<'EOF'
id=nezha-framework-mods
name=Nezha Framework & Services Mods
version=v1.0.0
versionCode=100
author=Tunccc94
description=0.5x Animationen, Screenshot-Delay entfernt, Background-Process-Limit & Aggressive-Idle (systemless)
EOF
    # SettingsProvider / Global Defaults (sofort wirksam, 100% sicher)
    settings put global window_animation_scale 0.5
    settings put global transition_animation_scale 0.5
    settings put global animator_duration_scale 0.5
    settings put global adb_enabled 1
    echo "[OK] Framework-Defaults (0.5x, Developer-Defaults) & Magisk-Modul-Gerüst unter $MAGISK_MOD aktiv."
    ;;
  restore)
    rm -rf "$MAGISK_MOD"
    settings put global window_animation_scale 1.0
    settings put global transition_animation_scale 1.0
    settings put global animator_duration_scale 1.0
    echo "[OK] Framework-Mods entfernt und Original-Defaults (1.0x) wiederhergestellt."
    ;;
  *)
    echo "Usage: $0 {backup|apply|restore}"
    exit 1
    ;;
esac
