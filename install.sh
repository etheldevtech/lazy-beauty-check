#!/bin/sh
# Install the lazy-beauty-check command, and the Grok plugin when grok is on PATH.
set -eu

ROOT=$(CDPATH= cd -- "$(dirname "$0")" && pwd)
PLUGIN="$ROOT/plugins/lazy-beauty-check"
BIN="$PLUGIN/bin/lazy-beauty-check"

if [ ! -f "$BIN" ]; then
  echo "Cannot find $BIN" >&2
  exit 1
fi

chmod +x "$BIN"
mkdir -p "$HOME/.local/bin"
ln -sfn "$BIN" "$HOME/.local/bin/lazy-beauty-check"
echo "Command: $HOME/.local/bin/lazy-beauty-check"

case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *)
    echo "Add this to your shell config so the command is found:"
    echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
    ;;
esac

if command -v grok >/dev/null 2>&1; then
  grok plugin marketplace add "$ROOT" || echo "Marketplace add did not complete. You can still install the plugin from the folder."
  grok plugin install "$PLUGIN" --trust
  echo "Grok plugin installed. Open a new Grok session, then run /lazy-beauty-check."
else
  echo "grok is not on PATH. The terminal command is installed."
  echo "Install Grok later if you also want /lazy-beauty-check inside Grok:"
  echo "  curl -fsSL https://x.ai/cli/install.sh | bash"
fi
