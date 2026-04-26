#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="$HOME/.config/karabiner/assets/complex_modifications"
mkdir -p "$TARGET_DIR"
cp "$(cd "$(dirname "$0")/.." && pwd)/dist/joycon.json" "$TARGET_DIR/switch_joycon_vibe_coding.json"

echo "Installed to $TARGET_DIR/switch_joycon_vibe_coding.json"
echo "Open Karabiner-Elements > Complex Modifications > Add rule to import it."
