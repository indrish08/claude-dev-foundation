#!/usr/bin/env bash
# PreToolUse: block branch names and PR titles that break AGENTS.md before Claude uses them.
# Covers git and gh commands in Bash, and GitHub MCP tools. The names workflow covers everything else.
input=$(cat)
cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
checker=.github/scripts/check-names.sh
nl=$'\n'

block() { echo "Blocked: $1" >&2; exit 2; }
check() {
  [ -f "$checker" ] || block "$checker is missing, so names cannot be checked. Restore it."
  bash "$checker" "$1" "$2" || block "fix the $1 name and run the command again. Do not bypass this check."
}
check_branch() { case "$1" in main|master|HEAD|'') ;; *) check branch "$1" ;; esac; }
# First JSON string field with this name, unescaped.
field() {
  local raw
  raw=$(printf '%s' "$input" | grep -oE "\"$1\"[[:space:]]*:[[:space:]]*\"(\\\\.|[^\"\\\\])*\"" | head -n 1)
  [ -n "$raw" ] || return 0
  raw=$(printf '%s' "$raw" | sed -E 's/^"[^"]*"[[:space:]]*:[[:space:]]*"//; s/"$//')
  raw=${raw//\\\\/$'\001'}   # protect escaped backslashes
  raw=${raw//\\\"/\"}
  raw=${raw//\\n/$nl}
  raw=${raw//\\t/ }
  printf '%s' "${raw//$'\001'/\\}"
}

tool=$(field tool_name)
case "$tool" in
  mcp__*)
    title=$(field title)
    case "$tool" in
      *create_pull_request) check title "$title"; head=$(field head); check_branch "${head#*:}" ;;
      *update_pull_request) [ -z "$title" ] || check title "$title" ;;
      *) check_branch "$(field branch)" ;;
    esac
    exit 0 ;;
esac

cmd=$(field command)
cmd=${cmd//\\$nl/ }
start="(^|[;&|(\`$nl])[[:space:]]*"
git="${start}git([[:space:]]+-([^[:space:]\"']|\"[^\"]*\"|'[^']*')+([[:space:]]+[^-[:space:]]([^[:space:]\"']|\"[^\"]*\"|'[^']*')*)?)*[[:space:]]+"

# New or renamed branches. Names held in shell variables are caught at commit or push.
re="${git}(checkout[[:space:]]+-[bB]|switch[[:space:]]+(-[cC]|--create)|worktree[[:space:]]+add[[:space:]]+-[bB])[[:space:]]+[\"']?([^[:space:]\"';&|)]+)"
[[ $cmd =~ $re ]] && name=${BASH_REMATCH[8]} && [[ $name != *'$'* ]] && check_branch "$name"
re="${git}branch[[:space:]]+(-[mM]|--move)[[:space:]]+([^;&|)$nl]+)"
if [[ $cmd =~ $re ]]; then
  read -ra words <<< "${BASH_REMATCH[7]//[\"\']/}"
  name=
  for w in "${words[@]}"; do [[ $w == *[\<\>]* ]] && break; name=$w; done
  [[ $name == *'$'* ]] || check_branch "$name"
fi

# Commits and pushes: the current branch and any branch named in the push.
re="git[^$nl]*[[:space:]](commit|push)([[:space:];&|)]|\$)"
if [[ $cmd =~ $re ]]; then
  check_branch "$(git rev-parse --abbrev-ref HEAD 2>/dev/null)"
fi
re="${git}push([[:space:]]+[^;&|)$nl]+)"
args=
[[ $cmd =~ $re ]] && args=${BASH_REMATCH[6]//[\"\']/}
if [ -n "$args" ] && [[ ! $args =~ [[:space:]](-d|--delete)([[:space:]]|$) ]]; then
  read -ra words <<< "$args"
  for w in "${words[@]}"; do
    case "$w" in
      *'$'*|-*|:*|*://*|*@*:*|*:refs/tags/*) ;;
      *:*) w=${w##*:}; check_branch "${w#refs/heads/}" ;;
      *) git show-ref --verify --quiet "refs/heads/$w" && check_branch "$w" ;;
    esac
  done
fi

# Pull requests opened or renamed with gh.
gh="${start}([A-Za-z_]+=[^[:space:]]*[[:space:]]+)*gh[[:space:]]+"
write="[[:space:]](-f|-F|--field|--raw-field|--input|(-X|--method)[[:space:]=]*POST)"
create="${gh}pr[[:space:]]+(create|new)([[:space:]]|\$)"
edit="${gh}pr[[:space:]]+edit[[:space:]]"
api="${gh}api[[:space:]][^$nl]*/pulls[\"']?([[:space:]]|\$)"
api_edit="${gh}api[[:space:]][^$nl]*/pulls/[^/[:space:]]+([[:space:]]|\$)"
mode=
if [[ $cmd =~ $create ]]; then mode=cli need=1
elif [[ $cmd =~ $edit ]]; then mode=cli need=
elif [[ $cmd =~ $api && $cmd =~ $write && ! $cmd =~ (-X|--method)[[:space:]=]*GET ]]; then mode=api need=1
elif [[ $cmd =~ $api_edit ]]; then mode=api need=
fi
[ -n "$mode" ] || exit 0
title=
if [ $mode = cli ]; then
  flag="[[:space:]](--title|-t)[[:space:]=]+"
  patterns=("$flag\"([^\"]*)\"" "$flag'([^']*)'" "$flag([^[:space:]\"']+)")
else
  patterns=("()\"title=([^\"]*)\"" "()'title=([^']*)'" "([[:space:]])title=\"([^\"]*)\"" "([[:space:]])title='([^']*)'" "([[:space:]])title=([^[:space:]\"']+)")
fi
for re in "${patterns[@]}"; do [[ $cmd =~ $re ]] && title=${BASH_REMATCH[2]} && break; done
[ -n "$title" ] && check title "$title"
[ -z "$title" ] && [ -n "$need" ] && block "write the PR title directly in the command so it can be checked."
exit 0
