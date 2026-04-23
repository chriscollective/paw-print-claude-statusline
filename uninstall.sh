#!/bin/bash
# paw-print-claude-statusline uninstaller

set -e

CLAUDE_DIR="$HOME/.claude"
STATUSLINE_DEST="$CLAUDE_DIR/statusline.sh"
SETTINGS_FILE="$CLAUDE_DIR/settings.json"

pink='\033[38;2;228;150;155m'
green='\033[38;2;110;190;140m'
yellow='\033[38;2;220;200;100m'
reset='\033[0m'

info()    { printf "${pink}🐾${reset} %b\n" "$1"; }
success() { printf "${green}✓${reset}  %b\n" "$1"; }
warn()    { printf "${yellow}!${reset}  %b\n" "$1"; }

echo ""
info "Uninstalling paw-print-claude-statusline..."
echo ""

# Remove statusline.sh
if [ -f "$STATUSLINE_DEST" ]; then
    backup="$STATUSLINE_DEST.uninstall-backup.$(date +%Y%m%d-%H%M%S)"
    mv "$STATUSLINE_DEST" "$backup"
    success "Removed statusline.sh (backup at $backup)"
else
    warn "No statusline.sh found to remove"
fi

# Remove statusLine config from settings.json
if [ -f "$SETTINGS_FILE" ]; then
    backup="$SETTINGS_FILE.uninstall-backup.$(date +%Y%m%d-%H%M%S)"
    cp "$SETTINGS_FILE" "$backup"
    tmp=$(mktemp)
    jq 'del(.statusLine)' "$SETTINGS_FILE" > "$tmp"
    mv "$tmp" "$SETTINGS_FILE"
    success "Removed statusLine config from settings.json"
    warn "Settings backup at $backup"
fi

echo ""
info "Uninstall complete. Restart Claude Code to apply. 👋"
echo ""
