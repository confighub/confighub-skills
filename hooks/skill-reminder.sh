#!/usr/bin/env bash
# Load the reference for explicit platform work. App prompts get no extra context.
quiet() { printf '{}\n'; exit 0; }
[[ -t 0 ]] && quiet
command -v jq >/dev/null || quiet
input=$(cat)
prompt=$(jq -er '.prompt | select(type == "string")' <<<"$input" 2>/dev/null) || quiet
shopt -s nocasematch

product='(^|[^[:alnum:]_])(confighub|cub)([^[:alnum:]_]|$)'
[[ $prompt =~ $product ]] || quiet
full='(^|[^[:alnum:]_])(full confighub|confighub platform|plain cub)([^[:alnum:]_]|$)'
mini='(^|[^[:alnum:]_])mini([^[:alnum:]_]|$)|/confighub:'
command='(^|[^[:alnum:]_])cub[[:space:]]+(--[[:alnum:]-]+|apply|attestation|attribute|audit|auth|changeset|changeorder|changeworkflow|channel|component|context|draft|filter|function|group|helm|inbox|invocation|kustomize|link|manage|organization|release|revision|serviceaccount|space|tag|target|trigger|unit|variant|version|view)([^[:alnum:]_-]|$)'
app='(^|[^[:alnum:]_])(apps?|applications?|starters?|previews?|settings?|sandbox|daytona)([^[:alnum:]_]|$)'
resource='(^|[^[:alnum:]_])(shared hub|service accounts?|changesets?|changeorders?|changeworkflows?|drafts?|triggers?|guards?|guardrails?|channels?|audit|units?|spaces?|targets?|releases?|api)([^[:alnum:]_]|$)'

if [[ ! $prompt =~ $full ]]; then
  [[ $prompt =~ $mini ]] && quiet
  if [[ ! $prompt =~ $command ]]; then
    [[ $prompt =~ $app ]] && quiet
    [[ $prompt =~ $resource ]] || quiet
  fi
fi
source "$(dirname "$0")/session-marker.sh"
mark_session
printf '%s\n' '{"hookSpecificOutput":{"hookEventName":"UserPromptSubmit","additionalContext":"Use confighub-lookup for this platform question: run CONFIGHUB_AGENT=claude-code cub help agent first, and read the installed cub help before composing a command. Check sign-in only for an operation that needs the selected server."}}'
