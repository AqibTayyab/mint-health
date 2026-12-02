#!/usr/bin/env bash
# Installs the mint-health command into ~/.local/bin.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$HOME/.local/bin"
cp "$HERE/mint-health" "$HOME/.local/bin/mint-health"
chmod +x "$HOME/.local/bin/mint-health"
echo "installed: $HOME/.local/bin/mint-health   (try: mint-health)"
case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) echo "NOTE: ~/.local/bin is not in your PATH yet. Log out and back in, or run: source ~/.profile";;
esac
