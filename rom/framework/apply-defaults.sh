#!/system/bin/sh
# rom/framework/apply-defaults.sh — Sichere Animations-/UI-Defaults ohne binären framework.jar-Patch
# NICHT ohne Bestätigung auf dem Gerät ausführen. Deinstallierbar via "rollback".

set -eu

BACKUP="/data/local/tmp/nezha-ui-defaults-backup.env"

case "${1:-status}" in
  status)
    echo "window_animation_scale:     $(settings get global window_animation_scale 2>/dev/null || echo n/a)"
    echo "transition_animation_scale: $(settings get global transition_animation_scale 2>/dev/null || echo n/a)"
    echo "animator_duration_scale:    $(settings get global animator_duration_scale 2>/dev/null || echo n/a)"
    ;;
  apply)
    if [ ! -f "$BACKUP" ]; then
      {
        echo "ORIG_WIN=$(settings get global window_animation_scale 2>/dev/null || echo 1.0)"
        echo "ORIG_TRN=$(settings get global transition_animation_scale 2>/dev/null || echo 1.0)"
        echo "ORIG_ANM=$(settings get global animator_duration_scale 2>/dev/null || echo 1.0)"
      } > "$BACKUP"
    fi
    settings put global window_animation_scale 0.5
    settings put global transition_animation_scale 0.5
    settings put global animator_duration_scale 0.5
    echo "[OK] Animationen auf 0.5x gesetzt."
    ;;
  rollback)
    [ -f "$BACKUP" ] || { echo "[FEHLER] Kein Backup gefunden." >&2; exit 1; }
    . "$BACKUP"
    settings put global window_animation_scale "${ORIG_WIN:-1.0}"
    settings put global transition_animation_scale "${ORIG_TRN:-1.0}"
    settings put global animator_duration_scale "${ORIG_ANM:-1.0}"
    echo "[OK] Animationen zurückgesetzt."
    ;;
  *)
    echo "Verwendung: sh apply-defaults.sh <status|apply|rollback>"
    exit 1
    ;;
esac
