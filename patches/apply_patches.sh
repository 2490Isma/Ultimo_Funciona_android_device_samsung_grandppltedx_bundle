#!/usr/bin/env bash
set -euo pipefail

TREE_DIR="${1:-$(pwd)}"
PATCH_DIR="$(cd "$(dirname "$0")" && pwd)"

for patch in "$PATCH_DIR"/*.patch; do
  [ -e "$patch" ] || continue
  base="$(basename "$patch" .patch)"
  repo_rel="${base//_//}"
  # Ajuste si algún path real tiene guiones bajos en su nombre:
  if [ ! -d "$TREE_DIR/$repo_rel" ]; then
    echo "[WARN] Ruta no encontrada directamente: $repo_rel (revisar $patch)"
    continue
  fi
  echo ">>> Aplicando $(basename "$patch") en $repo_rel"
  if git -C "$TREE_DIR/$repo_rel" apply --reverse --check "$patch" 2>/dev/null; then
    echo "    Ya estaba aplicado, omitiendo."
  else
    git -C "$TREE_DIR/$repo_rel" apply --check "$patch"
    git -C "$TREE_DIR/$repo_rel" apply "$patch"
    echo "    OK."
  fi
done
