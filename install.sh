#!/usr/bin/env bash
set -euo pipefail

UUID="collapsible-systray@feuerfuchs.eu"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$SCRIPT_DIR/$UUID"
DEST_ROOT="${XDG_DATA_HOME:-$HOME/.local/share}/cinnamon/applets"
DEST_DIR="$DEST_ROOT/$UUID"

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: applet directory not found: $SOURCE_DIR" >&2
    exit 1
fi

mkdir -p "$DEST_ROOT"

if [ -e "$DEST_DIR" ]; then
    BACKUP_DIR="$DEST_DIR.backup.$(date +%Y%m%d-%H%M%S)"
    echo "Existing applet found; moving it to:"
    echo "  $BACKUP_DIR"
    mv "$DEST_DIR" "$BACKUP_DIR"
fi

cp -a "$SOURCE_DIR" "$DEST_DIR"

echo "Installed Collapsible Systray to:"
echo "  $DEST_DIR"
echo
echo "Next steps:"
echo "  1. Disable/remove System Tray and XApp Status Applet."
echo "  2. Add 'Collapsible Systray' from the Applets settings."
echo "  3. If it is not listed, restart Cinnamon with Ctrl+Alt+Esc."
