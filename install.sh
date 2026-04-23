#!/bin/bash
# paw-print-claude-statusline installer
# Install a cute statusline for Claude Code with paw-pink usage bars 🐾

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
CLAUDE_DIR="$HOME/.claude"
STATUSLINE_DEST="$CLAUDE_DIR/statusline.sh"
SETTINGS_FILE="$CLAUDE_DIR/settings.json"

pink='\033[38;2;228;150;155m'
green='\033[38;2;110;190;140m'
yellow='\033[38;2;220;200;100m'
red='\033[38;2;220;120;120m'
dim='\033[2m'
reset='\033[0m'

info()    { printf "${pink}🐾${reset} %b\n" "$1"; }
success() { printf "${green}✓${reset}  %b\n" "$1"; }
warn()    { printf "${yellow}!${reset}  %b\n" "$1"; }
error()   { printf "${red}✗${reset}  %b\n" "$1"; }

echo ""
info "${pink}Installing paw-print-claude-statusline...${reset}"
echo ""

# ── Step 1: Check dependencies ──────────────────────────
info "Checking dependencies..."

missing_deps=()
for cmd in jq curl awk; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        missing_deps+=("$cmd")
    fi
done

if [ ${#missing_deps[@]} -ne 0 ]; then
    error "Missing required tools: ${missing_deps[*]}"
    echo ""
    echo "Install them first:"
    echo "  macOS:          brew install ${missing_deps[*]}"
    echo "  Ubuntu/Debian:  sudo apt install ${missing_deps[*]}"
    echo "  Fedora:         sudo dnf install ${missing_deps[*]}"
    exit 1
fi
success "All dependencies found (jq, curl, awk)"

# ── Step 2: Ensure ~/.claude exists ─────────────────────
if [ ! -d "$CLAUDE_DIR" ]; then
    warn "~/.claude directory not found"
    echo "    Please install Claude Code first: https://claude.com/claude-code"
    exit 1
fi
success "~/.claude directory exists"

# ── Step 3: Back up existing statusline ─────────────────
if [ -f "$STATUSLINE_DEST" ]; then
    backup="$STATUSLINE_DEST.backup.$(date +%Y%m%d-%H%M%S)"
    cp "$STATUSLINE_DEST" "$backup"
    warn "Existing statusline.sh backed up to:"
    echo "    $backup"
fi

# ── Step 4: Install statusline.sh ───────────────────────
cp "$SCRIPT_DIR/statusline.sh" "$STATUSLINE_DEST"
chmod +x "$STATUSLINE_DEST"
success "Installed statusline.sh to $STATUSLINE_DEST"

# ── Step 5: Update settings.json ────────────────────────
STATUSLINE_CONFIG='{"type":"command","command":"bash \"$HOME/.claude/statusline.sh\""}'

if [ -f "$SETTINGS_FILE" ]; then
    backup="$SETTINGS_FILE.backup.$(date +%Y%m%d-%H%M%S)"
    cp "$SETTINGS_FILE" "$backup"
    warn "Existing settings.json backed up to:"
    echo "    $backup"

    # Merge statusLine config into existing settings
    tmp=$(mktemp)
    jq --argjson sl "$STATUSLINE_CONFIG" '.statusLine = $sl' "$SETTINGS_FILE" > "$tmp"
    mv "$tmp" "$SETTINGS_FILE"
    success "Merged statusLine config into settings.json"
else
    # Create new settings.json with just the statusLine config
    jq -n --argjson sl "$STATUSLINE_CONFIG" '{statusLine: $sl}' > "$SETTINGS_FILE"
    success "Created settings.json with statusLine config"
fi

# ── Done ────────────────────────────────────────────────
echo ""
printf "${pink}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${reset}\n"
printf "${pink}  🐾 Installation complete! Enjoy your toe beans 🫘${reset}\n"
printf "${pink}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${reset}\n"
echo ""
echo "Next steps:"
echo "  1. Restart Claude Code (or open a new session)"
echo "  2. You should see the cute statusline with paw-pink usage bars"
echo ""
echo "To uninstall, run: ./uninstall.sh"
echo ""
