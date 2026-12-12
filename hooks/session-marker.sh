# Sourced by the hooks. Each session gets the pointer to confighub-lookup once from the hook that
# runs after a cub command, and not at all when a prompt about ConfigHub already gave it.
# Requires $input, the hook's JSON input.
marker_dir="${CLAUDE_PLUGIN_DATA:-${TMPDIR:-/tmp}/confighub-skills}"
session_marker() {
  local session
  session=$(jq -er '.session_id | select(type == "string" and test("^[A-Za-z0-9_-]+$"))' <<<"$input" 2>/dev/null) || return 1
  printf '%s/session-%s\n' "$marker_dir" "$session"
}
mark_session() {
  local marker
  marker=$(session_marker) || return 0
  mkdir -p "$marker_dir" 2>/dev/null || return 0
  find "$marker_dir" -name 'session-*' -mtime +7 -delete 2>/dev/null
  : >"$marker" 2>/dev/null
  return 0
}
