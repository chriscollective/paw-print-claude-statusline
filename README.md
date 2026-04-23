<p align="center">
  <img src="assets/paw-print.png" alt="paw-print-claude-statusline" width="100%">
</p>

# 🐾 paw-print-claude-statusline

A cute, information-rich statusline for [Claude Code](https://claude.com/claude-code) with **paw-pink** usage bars 🫘

## ✨ Features

- 🤖 **Model name** — which Claude model you're using
- 📝 **Context usage %** — color-coded (green → yellow → red)
- 📁 **Current directory** + Git branch (with dirty indicator `*`)
- ⏱ **Session duration** — how long you've been coding
- 💪 **Thinking effort level** — low / medium / high / xhigh
- 📊 **Rate limit bars** with paw-pink progress:
  - `current` — 5-hour usage window
  - `weekly` — 7-day usage window
  - `extra` — additional credits (if enabled)

## 📸 Preview

```
Claude Sonnet 4.6  │  ✍️ 32%  │  my-project (main*)  │  ⏱ 42m  │  ● xhigh

current ▰▰▰▱▱▱▱▱▱▱  28% ⟳ 6:30pm
weekly  ▰▰▰▰▰▰▱▱▱▱  61% ⟳ apr 25, 10:00am
```

## 🚀 Quick Install

```bash
git clone https://github.com/YOUR_USERNAME/paw-print-claude-statusline
cd paw-print-claude-statusline
./install.sh
```

Then **restart Claude Code** and enjoy 🎉

## 📦 Requirements

- [Claude Code](https://claude.com/claude-code) installed
- `jq` — JSON processor
- `curl` — for fetching usage data
- `awk` — for number formatting (usually pre-installed)
- macOS or Linux (Windows via WSL)

**Install jq:**

```bash
# macOS
brew install jq

# Ubuntu/Debian
sudo apt install jq

# Fedora
sudo dnf install jq
```

## 🛠 Manual Install

If you prefer to do it yourself:

1. **Copy the statusline script:**
   ```bash
   cp statusline.sh ~/.claude/statusline.sh
   chmod +x ~/.claude/statusline.sh
   ```

2. **Add to `~/.claude/settings.json`:**
   ```json
   {
     "statusLine": {
       "type": "command",
       "command": "bash \"$HOME/.claude/statusline.sh\""
     }
   }
   ```

3. **Restart Claude Code.**

## 🗑 Uninstall

```bash
./uninstall.sh
```

This backs up and removes `statusline.sh` and the `statusLine` config.

## 🎨 Customization

Open `~/.claude/statusline.sh` and tweak:

- **Colors** (lines 12–22) — RGB values for each accent
- **`pawpink`** — the signature color for usage bars
- **Bar width** (line 288: `bar_width=10`) — make bars longer/shorter
- **Thresholds** in `color_for_pct()` — when bars turn yellow/red

### Example: change paw-pink to baby blue

```bash
# In statusline.sh, line 21:
pawpink='\033[38;2;150;200;230m'   # baby blue
```

## 🔐 Security

The statusline reads your Claude OAuth token from:
- **macOS**: Keychain (`security find-generic-password`)
- **Linux**: `~/.claude/.credentials.json` or `secret-tool`

It uses this token to call Anthropic's usage API (`/api/oauth/usage`) to show your
rate-limit bars. **Your token stays on your machine** — the script doesn't send it
anywhere except to Anthropic's official API.

Responses are cached to `/tmp/claude/statusline-usage-cache.json` for 5 minutes to
avoid hammering the API.

## 🐛 Troubleshooting

### Statusline doesn't appear
- Run `bash ~/.claude/statusline.sh <<< '{}'` to test manually
- Check `~/.claude/settings.json` has the `statusLine` config
- Restart Claude Code completely

### Rate-limit bars missing
- Make sure you're logged into Claude Code
- Check `jq` is installed: `which jq`
- Try deleting cache: `rm /tmp/claude/statusline-usage-cache.json`

### Shows "Claude" only
- The script received empty input — this is normal on first load or errors
- Check file permissions: `ls -la ~/.claude/statusline.sh` (should be `-rwxr-xr-x`)

## 📄 License

MIT — do whatever you want 🐾

## 🫶 Credits

Built with love by a cat person. The `pawpink` color is inspired by the world's
cutest toe beans 🫘
