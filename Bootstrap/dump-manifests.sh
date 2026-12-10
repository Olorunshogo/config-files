#!/usr/bin/env bash
# Refreshes the package lists in this folder from the current machine.
# Only records what a fresh install of a tool would not bring back on its own.

set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Crates installed from a local path are skipped: they need their source checkout, not crates.io.
if command -v cargo >/dev/null; then
  cargo install --list | grep -E '^[a-z]' | grep -v '(/' | awk '{print $1}' >"$DIR/cargo-crates.txt"
fi

if command -v code >/dev/null; then
  code --list-extensions >"$DIR/vscode-extensions.txt"
fi

if command -v apt-mark >/dev/null; then
  apt-mark showmanual >"$DIR/apt-packages.txt"
fi

git -C "$DIR" status --short -- .
