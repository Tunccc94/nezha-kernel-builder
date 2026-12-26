#!/system/bin/sh
# J1: Erzeugt wählbare Magisk-Feature-ZIPs (systemless, deinstallierbar)
set -eu

OUT_DIR="$(dirname "$0")/out"
mkdir -p "$OUT_DIR"

build_magisk_zip() {
  local id="$1"
  local name="$2"
  local desc="$3"
  local work="/tmp/magisk_$id"
  rm -rf "$work"
  mkdir -p "$work/META-INF/com/google/android" "$work/system/product/overlay"

  cat > "$work/module.prop" <<EOF
id=$id
name=$name
version=v1.0.0
versionCode=100
author=Tunccc94
description=$desc (nezha / LineageOS 24 / Magisk systemless)
EOF

  cat > "$work/META-INF/com/google/android/update-binary" <<'EOF'
#!/sbin/sh
umask 022
ui_print() { echo "ui_print $1"; echo "ui_print"; }
OUTFD=$2
ZIPFILE=$3
MODPATH=/data/adb/modules_update/$(grep_prop id "$TMPDIR/module.prop" 2>/dev/null || echo "nezha_feature")
mkdir -p "$MODPATH"
unzip -o "$ZIPFILE" -d "$MODPATH" >&2
ui_print "- Installiert: $MODPATH (deinstallierbar über Magisk)"
EOF
  echo "#MAGISK" > "$work/META-INF/com/google/android/updater-script"

  if command -v zip >/dev/null 2>&1; then
    (cd "$work" && zip -qr "$OUT_DIR/${id}.zip" .)
    echo "[OK] Gebaut: $OUT_DIR/${id}.zip"
  else
    echo "[WARN] 'zip' nicht gefunden — Modulstruktur liegt unter $work"
  fi
}

build_magisk_zip "nezha-qs-tiles" "Nezha Custom QS Tiles" "Eigene QuickSettings Tiles via RRO"
build_magisk_zip "nezha-statusbar-tuner" "Nezha Statusbar Tuner" "Icon-Verstecken, Uhr-Position, Batterie-Stil"
build_magisk_zip "nezha-advanced-reboot" "Nezha Advanced Reboot" "Recovery/Bootloader/SafeMode im Power-Menü"
build_magisk_zip "nezha-inapp-gestures" "Nezha Hardware Gestures" "Squeeze & Double-Tap auf Hardware-Buttons"
build_magisk_zip "nezha-aosp-rro" "Nezha AOSP RRO Pack" "Systemless AOSP-Modifikationen via RRO"
