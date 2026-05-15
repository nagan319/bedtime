#!/usr/bin/env bash
set -e

REPO="$(cd "$(dirname "$0")" && pwd)"

ln -sf "$REPO/bedtime" "$HOME/.local/bin/bedtime"
ln -sf "$REPO/.koans"  "$HOME/.koans"

# crontab entry (idempotent — removes old bedtime lines, adds current)
ENTRY="0 23 * * * $HOME/.local/bin/bedtime"
{ crontab -l 2>/dev/null | grep -v 'bedtime' || true; echo "$ENTRY"; } | crontab -

echo "installed"
