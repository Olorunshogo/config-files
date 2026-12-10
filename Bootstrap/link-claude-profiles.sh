#!/usr/bin/env bash
# Rewires every ~/.claudeN profile onto the shared ~/.claude home, then
# restores the Cloudflare skill links into ~/.claude/skills.
# Safe to re-run. Usage: link-claude-profiles.sh [N ...] (default: profiles already on disk).

set -euo pipefail

SHARED="$HOME/.claude"
mkdir -p "$SHARED/skills"

if [ "$#" -gt 0 ]; then
  profiles=()
  for n in "$@"; do profiles+=("$HOME/.claude$n"); done
else
  shopt -s nullglob
  profiles=("$HOME"/.claude[0-9]*)
  shopt -u nullglob
fi

# === Profiles
for p in "${profiles[@]}"; do
  mkdir -p "$p"
  for item in skills CLAUDE.md settings.json; do
    target="$p/$item"
    # A real file or folder here holds unique content, so move it aside instead of replacing it.
    if [ -e "$target" ] && [ ! -L "$target" ]; then
      mv "$target" "$target.backup"
      echo "moved aside: $target -> $target.backup"
    fi
    ln -sfn "$SHARED/$item" "$target"
  done
  echo "linked: $p"
done

# === Cloudflare skills
# The marketplace is fetched by extraKnownMarketplaces in settings.json the first time any profile starts Claude Code.
cf=""
for d in "$SHARED"/plugins/marketplaces/cloudflare/skills "$HOME"/.claude[0-9]*/plugins/marketplaces/cloudflare/skills; do
  if [ -d "$d" ]; then
    cf="$d"
    break
  fi
done

if [ -z "$cf" ]; then
  echo "cloudflare marketplace not found yet: start claude once, then re-run this script"
  exit 0
fi

for s in "$cf"/*/; do
  name="$(basename "$s")"
  ln -sfn "${s%/}" "$SHARED/skills/$name"
done
echo "cloudflare skills linked from $cf"
