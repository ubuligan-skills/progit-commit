#!/bin/sh
# Install progit-commit for Claude Code, Codex, Junie and Cursor (user level).
# Usage: sh install.sh            -> all agents
#        sh install.sh codex junie -> selected agents
set -e
src=$(cd "$(dirname "$0")" && pwd)
[ $# -eq 0 ] && set -- claude codex junie cursor
for a in "$@"; do
  case $a in
    claude) d="$HOME/.claude/skills" ;;
    codex)  d="$HOME/.codex/skills" ;;
    junie)  d="$HOME/.junie/skills" ;;
    cursor) d="$HOME/.cursor/skills" ;;
    *) echo "unknown agent: $a (claude|codex|junie|cursor)"; exit 1 ;;
  esac
  mkdir -p "$d/progit-commit"
  cp "$src/SKILL.md" "$d/progit-commit/SKILL.md"
  echo "$a -> $d/progit-commit"
done
