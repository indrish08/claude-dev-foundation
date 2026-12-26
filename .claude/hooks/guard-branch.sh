#!/usr/bin/env bash
# PreToolUse (Bash): block commits and pushes on generated branch names.
input=$(cat)
printf '%s' "$input" | grep -Eq 'git[^"]*[[:space:]](commit|push)([[:space:]]|")' || exit 0
cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null) || exit 0
# Generated names: prefix/<word>-<word>-<id>, e.g. claude/eager-newton-nz06y4.
# The id must contain a digit, so names like fix/timer-reload-drift are allowed.
if printf '%s' "$branch" | grep -Eq '^[a-z]+/[a-z]+-[a-z]+-[a-z0-9]{4,}$' &&
   printf '%s' "${branch##*-}" | grep -q '[0-9]'; then
  echo "Blocked: branch '$branch' has a generated name. Rename it first (git branch -m <type>/<description>), as AGENTS.md requires." >&2
  exit 2
fi
exit 0
