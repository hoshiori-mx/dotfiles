#!/usr/bin/env bash
# Install this dotfiles repo into $HOME using GNU stow.
# Usage: ./install.sh          (stows everything)
#        stow -t ~ <package>   (stow a single package)
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$REPO_DIR"

if ! command -v stow >/dev/null 2>&1; then
    echo "error: GNU stow is not installed." >&2
    echo "  Arch:        sudo pacman -S stow" >&2
    echo "  Debian/Ubuntu: sudo apt install stow" >&2
    echo "  Fedora:      sudo dnf install stow" >&2
    exit 1
fi

for pkg in nvim noctalia umbriel luciole kitty starship fish mpv fastfetch; do
    stow -t "$HOME" "$pkg"
    echo "  stowed: $pkg"
done

echo "Done. All packages symlinked into \$HOME."