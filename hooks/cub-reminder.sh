#!/usr/bin/env bash
# Point the agent at confighub-lookup the first time a session runs cub, if no prompt about
# ConfigHub has already done so.
quiet() { printf '{}\n'; exit 0; }
[[ -t 0 ]] && quiet
command -v jq >/dev/null || quiet
input=$(cat)
command=$(jq -er 'select(.tool_name == "Bash") | .tool_input.command | select(type == "string")' <<<"$input" 2>/dev/null) || quiet

# cub as a command word, but not the mini plugin, which is for app work.
start='(^|[[:space:];&|(`])'
cub="${start}cub[[:space:]]"
mini="${start}cub[[:space:]]+mini([^[:alnum:]_-]|\$)"
[[ $command =~ $cub ]] || quiet
[[ $command =~ $mini ]] && quiet

source "$(dirname "$0")/session-marker.sh"
marker=$(session_marker) || quiet
[[ -e $marker ]] && quiet
mark_session
printf '%s\n' '{"hookSpecificOutput":{"hookEventName":"PostToolUse","additionalContext":"This session runs cub. Before composing more cub commands, use confighub-lookup: run CONFIGHUB_AGENT=claude-code cub help agent, then the help topic for the task, and read the --help of each cub command before running it."}}'
