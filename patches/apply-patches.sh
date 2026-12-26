#!/usr/bin/env sh
# Wendet alle .patch-Dateien in patches/ auf ein LineageOS-Source-Tree-Verzeichnis an
set -eu
TARGET_DIR="${1:-.}"
PATCH_DIR="$(cd "$(dirname "$0")" && pwd)"

for p in "$PATCH_DIR"/*.patch; do
  echo "[APPLY] $p -> $TARGET_DIR"
  git -C "$TARGET_DIR" apply --check "$p" && git -C "$TARGET_DIR" apply "$p"
done
echo "[OK] Alle Patches angewendet."
