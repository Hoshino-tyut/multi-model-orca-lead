#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${1:-$HOME/.agents/skills}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/skills/multi-model-orca-lead"
DEST="$TARGET_DIR/multi-model-orca-lead"

mkdir -p "$TARGET_DIR"
rm -rf "$DEST"
cp -R "$SRC" "$DEST"

echo "Installed multi-model-orca-lead skill to: $DEST"
echo "Start a new agent session and say: '按老规矩多模型开工' or mention 'multi-model-orca-lead'."
