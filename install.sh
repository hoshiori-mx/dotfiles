#!/usr/bin/env bash
# Install this dotfiles repo into $HOME using dotter.
# Usage: ./install.sh    (deploys everything selected in .dotter/local.toml)
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$REPO_DIR"

if ! command -v dotter >/dev/null 2>&1; then
    echo "error: dotter is not installed." >&2
    echo "  Arch:        yay -S dotter-rs-bin   (or: paru -S dotter-rs-bin)" >&2
    echo "  macOS:       brew install dotter" >&2
    echo "  Cargo:       cargo install dotter" >&2
    echo "  Or download a prebuilt binary from" >&2
    echo "  https://github.com/SuperCuber/dotter/releases into ~/.local/bin" >&2
    exit 1
fi

# Create a machine-local config from the example if none exists.
if [ ! -f .dotter/local.toml ]; then
    cp .dotter/local.toml.example .dotter/local.toml
    echo "Created .dotter/local.toml (edit it to select packages for this machine)."
fi

echo "Deploying (dry run first)..."
dotter deploy --dry-run
echo
echo "Deploying..."
dotter deploy

echo "Done. Configs deployed to their targets."