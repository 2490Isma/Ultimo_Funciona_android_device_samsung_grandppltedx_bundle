#!/usr/bin/env bash
set -e
TARGET_TREE="${1:-/serverhive3/isma2490/lineage18_grandppltedx_ayuso}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$TARGET_TREE/device/samsung" "$TARGET_TREE/vendor/samsung" "$TARGET_TREE/kernel/samsung"
rsync -a --delete "$SCRIPT_DIR/device/samsung/grandppltedx/" "$TARGET_TREE/device/samsung/grandppltedx/"
rsync -a --delete "$SCRIPT_DIR/vendor/samsung/grandppltedx/" "$TARGET_TREE/vendor/samsung/grandppltedx/"
rsync -a --delete "$SCRIPT_DIR/kernel/samsung/grandppltedx/" "$TARGET_TREE/kernel/samsung/grandppltedx/"
echo "Listo: device, vendor y kernel sincronizados en $TARGET_TREE"

# Aplicar parches obligatorios del árbol (libui, GLESRenderEngine, VTS, etc.)
if [ -x "$(dirname "$0")/patches/apply_patches.sh" ]; then
  "$(dirname "$0")/patches/apply_patches.sh" "${1:-$(pwd)}"
fi
