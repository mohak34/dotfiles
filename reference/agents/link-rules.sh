#!/usr/bin/env bash
# Copy this script to the root of your private rules library before running it.
set -euo pipefail
root=$(cd "$(dirname "$0")" && pwd)
if [[ ! -f "$root/AGENTS.md" || ! -f "$root/global/AGENTS.md" ]]; then
  echo "Expected AGENTS.md and global/AGENTS.md beside the script." >&2
  exit 1
fi

link() {
  local src=$1 dst=$2
  if [[ -e "$dst" || -L "$dst" ]]; then
    if [[ ! "$src" -ef "$dst" ]]; then echo "Kept existing: $dst" >&2; fi
    return 0
  fi
  mkdir -p "$(dirname "$dst")"
  ln -sT "$src" "$dst"
}

link "$root/AGENTS.md" "$root/CLAUDE.md"
for dst in "$HOME"/{.config/opencode/AGENTS.md,.codex/AGENTS.md,.claude/CLAUDE.md,.gemini/AGENTS.md}; do
  if [[ -d "$(dirname "$dst")" ]]; then link "$root/global/AGENTS.md" "$dst"; fi
done
for cfg in "$HOME"/.t3/userdata/providers/antigravity/*/config; do
  if [[ -d "$cfg" ]]; then link "$root/global/AGENTS.md" "$cfg/AGENTS.md"; fi
done
for skill in "$root"/skills/*; do
  [[ -f "$skill/SKILL.md" ]] || continue
  for dir in "$HOME"/.agents/skills "$HOME"/.claude/skills; do
    link "$skill" "$dir/$(basename "$skill")"
  done
done
