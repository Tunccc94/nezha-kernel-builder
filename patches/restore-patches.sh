#!/usr/bin/env sh
# Macht alle .patch-Dateien aus patches/ rückgängig
set -eu
TARGET_DIR="${1:-.}"
PATCH_DIR="$(cd "$(dirname "$0")" && pwd)"

for p in "$PATCH_DIR"/*.patch; do
  echo "[RESTORE] $p <- $TARGET_DIR"
  git -C "$TARGET_DIR" apply -R --check "$p" && git -C "$TARGET_DIR" apply -R "$p"
done
echo "[OK] Alle Patches rückgängig gemacht."
