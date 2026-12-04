#!/bin/sh
# Install progit-commit for Claude Code, Codex, Junie and Cursor (user level).
# Usage: sh install.sh            -> all agents
#        sh install.sh codex junie -> selected agents
# An existing, different SKILL.md is kept as SKILL.md.bak.
set -e
src=$(cd "$(dirname "$0")" && pwd)
ver=$(sed -n 's/^  version: //p' "$src/SKILL.md")
[ $# -eq 0 ] && set -- claude codex junie cursor
for a in "$@"; do
  case $a in
    claude) d="$HOME/.claude/skills" ;;
    codex)  d="$HOME/.codex/skills" ;;
    junie)  d="$HOME/.junie/skills" ;;
    cursor) d="$HOME/.cursor/skills" ;;
    *) echo "unknown agent: $a (claude|codex|junie|cursor)"; exit 1 ;;
  esac
  t="$d/progit-commit/SKILL.md"
  mkdir -p "$d/progit-commit"
  if [ -f "$t" ] && cmp -s "$src/SKILL.md" "$t"; then
    echo "$a -> $t (v$ver, up to date)"; continue
  fi
  [ -f "$t" ] && cp "$t" "$t.bak"
  cp "$src/SKILL.md" "$t"
  cmp -s "$src/SKILL.md" "$t" || { echo "$a: verify failed for $t"; exit 1; }
  echo "$a -> $t (v$ver)"
done
