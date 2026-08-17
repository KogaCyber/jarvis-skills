#!/usr/bin/env bash
# jarvis-skills installer — copies skills and rules into your Claude Code config.
# Safe by default: never overwrites existing files.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DST="$HOME/.claude/skills"
RULES_DST="$HOME/.claude/rules"
JARVIS_DIR="$HOME/.jarvis"

installed=0 skipped=0

copy_no_clobber() { # src dst label
  if [ -e "$2" ]; then
    echo "  skip  $3 (already exists)"
    skipped=$((skipped + 1))
  else
    mkdir -p "$(dirname "$2")"
    cp -r "$1" "$2"
    echo "  add   $3"
    installed=$((installed + 1))
  fi
}

echo "Installing skills → $SKILLS_DST"
for skill in "$REPO_DIR"/skills/*/; do
  name="$(basename "$skill")"
  copy_no_clobber "$skill" "$SKILLS_DST/$name" "skill: $name"
done

echo "Installing rules → $RULES_DST"
for rule in "$REPO_DIR"/rules/*.md; do
  name="$(basename "$rule")"
  copy_no_clobber "$rule" "$RULES_DST/$name" "rule: $name"
done

echo "Creating JARVIS data dir → $JARVIS_DIR"
mkdir -p "$JARVIS_DIR/memory"

if [ ! -e "$HOME/CLAUDE.md" ]; then
  echo
  echo "Tip: no ~/CLAUDE.md found. Start from the template:"
  echo "  cp $REPO_DIR/templates/CLAUDE.md ~/CLAUDE.md"
fi

echo
echo "Done: $installed installed, $skipped skipped."
echo "Next: open Claude Code and say \"briefing\" — your JARVIS is listening."
