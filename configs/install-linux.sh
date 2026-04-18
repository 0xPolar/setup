#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
CONFIG_DIR="$HOME/.config"
BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d%H%M%S)"
backed_up=false

link() {
    local src="$1"
    local dest="$2"

    if [ -L "$dest" ]; then
        rm "$dest"
    elif [ -e "$dest" ]; then
        if [ "$backed_up" = false ]; then
            mkdir -p "$BACKUP_DIR"
            backed_up=true
        fi
        mv "$dest" "$BACKUP_DIR/$(basename "$dest")"
        echo "Backed up $dest -> $BACKUP_DIR/$(basename "$dest")"
    fi

    ln -s "$src" "$dest"
    echo "Linked $dest -> $src"
}

# Shared configs
for item in "$REPO_DIR"/shared/*/; do
    [ -d "$item" ] || continue
    name=$(basename "$item")
    link "$item" "$CONFIG_DIR/$name"
done

# Linux-specific configs
for item in "$REPO_DIR"/linux/*/; do
    [ -d "$item" ] || continue
    name=$(basename "$item")
    link "$item" "$CONFIG_DIR/$name"
done

echo ""
echo "Done! Restart your shell/WM to pick up changes."
if [ "$backed_up" = true ]; then
    echo "Backups saved to: $BACKUP_DIR"
fi
