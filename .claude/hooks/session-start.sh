#!/usr/bin/env bash
# SessionStart: inject the progress header so every session starts from the repository.
cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
echo "Repository is the source of truth. Run the session-resume skill before any other work."
if [ -f docs/PROGRESS.md ]; then
  echo "Current docs/PROGRESS.md header:"
  grep -m 6 '^>' docs/PROGRESS.md
fi
branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
[ -n "$branch" ] && echo "Current branch: $branch"
case "$branch" in
  main|master|HEAD|'') ;;
  *) bash .github/scripts/check-names.sh branch "$branch" 2>/dev/null ||
       echo "This branch name is invalid. Before the first commit, rename it: git branch -m <type>/<short-description> (AGENTS.md)." ;;
esac
exit 0
