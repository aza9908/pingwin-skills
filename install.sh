#!/bin/bash
# Установка скиллов PINGWIN для панели Claude в VS Code.
# Запуск: bash install.sh
set -e

SRC="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/.claude"

echo "Ставлю скиллы из: $SRC"
echo "Ставлю в:         $DEST"
echo ""

mkdir -p "$DEST/skills" "$DEST/agents"
cp -R "$SRC/skills/." "$DEST/skills/"
cp -R "$SRC/agents/." "$DEST/agents/"

COUNT=$(find "$DEST/skills" -maxdepth 1 -type d ! -name skills ! -name _shared | wc -l | tr -d ' ')
echo "Готово. Установлено скиллов: $COUNT"
echo ""
echo "Дальше:"
echo "  1. В VS Code нажмите Cmd+Shift+P и выберите Developer: Reload Window"
echo "  2. В панели Claude наберите /specify и проверьте, что скилл появился"
