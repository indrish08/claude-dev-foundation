#!/usr/bin/env bash
# Stop: remind once if commits were made after the last docs/PROGRESS.md update.
input=$(cat)
printf '%s' "$input" | grep -Eq '"stop_hook_active"[[:space:]]*:[[:space:]]*true' && exit 0
cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
[ -f docs/PROGRESS.md ] || exit 0
grep -q 'Run project-init' docs/PROGRESS.md && exit 0   # blank template
git diff --quiet -- docs/PROGRESS.md 2>/dev/null || exit 0   # being updated now
last=$(git log -1 --format=%H -- docs/PROGRESS.md 2>/dev/null)
[ -n "$last" ] || exit 0
newer=$(git rev-list --no-merges --count "$last"..HEAD 2>/dev/null)
if [ "${newer:-0}" -gt 0 ]; then
  echo "docs/PROGRESS.md was not updated after the last $newer commit(s). Update it with the progress-update skill, or say why no update is needed." >&2
  exit 2
fi
exit 0
