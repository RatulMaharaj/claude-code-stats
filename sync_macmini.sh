#!/bin/bash
# Sync the Mac mini's Claude Code data to this machine for the stats dashboard.
# Usage: ./sync_macmini.sh [user@host]
# Then run: python3 extract_stats.py
set -euo pipefail

REMOTE="${1:-mac-mini}"   # <-- set your Mac mini's SSH address (user@host or a ~/.ssh/config alias)
DEST="$HOME/claude-sync/macmini"

mkdir -p "$DEST"

echo "Syncing ~/.claude from $REMOTE ..."
rsync -az --delete "$REMOTE:~/.claude/" "$DEST/.claude/"

echo "Syncing ~/.claude.json from $REMOTE ..."
rsync -az "$REMOTE:~/.claude.json" "$DEST/.claude.json" || echo "  (no ~/.claude.json on remote, skipping)"

echo "Done. Now run: python3 extract_stats.py"
