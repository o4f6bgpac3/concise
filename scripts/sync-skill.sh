#!/usr/bin/env bash
set -euo pipefail

ROOT="$(git rev-parse --show-toplevel)"
SRC="$ROOT/skills/concise/SKILL.md"

cp "$SRC" "$ROOT/concise/SKILL.md"
cp "$SRC" "$ROOT/plugins/concise/skills/concise/SKILL.md"
cp "$SRC" "$ROOT/.cursor/skills/concise/SKILL.md"

cd "$ROOT/skills" && zip -r "$ROOT/concise.skill" concise/ > /dev/null

git add \
  "$ROOT/concise/SKILL.md" \
  "$ROOT/plugins/concise/skills/concise/SKILL.md" \
  "$ROOT/.cursor/skills/concise/SKILL.md" \
  "$ROOT/concise.skill"
