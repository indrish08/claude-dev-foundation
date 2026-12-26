#!/usr/bin/env bash
# PreToolUse (Bash): block commits and pushes on branches whose name breaks the AGENTS.md rule.
input=$(cat)
printf '%s' "$input" | grep -Eq 'git[^"]*[[:space:]](commit|push)([[:space:]]|")' || exit 0
cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null) || exit 0
case "$branch" in main|master|HEAD) exit 0 ;; esac
[ -f .github/scripts/check-names.sh ] || exit 0
if ! bash .github/scripts/check-names.sh branch "$branch"; then
  echo "Blocked: rename the branch first (git branch -m <type>/<description>)." >&2
  exit 2
fi
exit 0
