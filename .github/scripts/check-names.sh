#!/usr/bin/env bash
# Check a branch name or PR title against AGENTS.md. Used by the branch hook and the names workflow.
# Usage: check-names.sh branch <name> | title <title>
export LC_ALL=C
types='feat|fix|docs|chore|refactor|test|perf|ci'
word='[A-Z0-9][^[:space:]]*'
case "$1" in
  branch)
    [[ "$2" =~ ^(claude/($types)-|($types)/)[a-z0-9]+(-[a-z0-9]+)*$ ]] && exit 0
    echo "Invalid branch name '$2'. Use <type>/<short-kebab-description> with type $types, e.g. feat/today-timeline." >&2 ;;
  title)
    [[ "$2" =~ ^$word(\ $word)*\ -\ $word(\ $word){3,5}(\ \(v[0-9]+\.[0-9]+\.[0-9]+\))?$ ]] && exit 0
    echo "Invalid PR title '$2'. Use 'Area - Change': 4-6 words in the change, every word capitalised, optional (vX.Y.Z), e.g. 'Timer - Keep Time After Page Reload'." >&2 ;;
  *) echo "Usage: check-names.sh branch|title <value>" >&2 ;;
esac
exit 1
