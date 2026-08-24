#!/usr/bin/env bash
# Fuzzy blocker picker for the focused window's thread.
# Bound to tmux prefix-b.
#
# Runs fzf inside a display-popup (which provides a TTY; run-shell does not).
set -euo pipefail

AGENT_BIN="$HOME/.config/agent-tracker/bin/agent"
WINDOW="$(tmux display-message -p '#{window_id}' 2>/dev/null || true)"
CURRENT="$("$AGENT_BIN" goal current-thread --window="$WINDOW" 2>/dev/null || true)"

RESULT_FILE="$(mktemp "${TMPDIR:-/tmp}/blocker-pick.XXXXXX")"
trap 'rm -f "$RESULT_FILE"' EXIT

tmux display-popup -E -w 78% -h 40% \
  "$AGENT_BIN goal pick threads | fzf --prompt='blocked by> ' --height=100% --reverse --ansi > '$RESULT_FILE'" || true

LINE="$(cat "$RESULT_FILE" 2>/dev/null || true)"
[ -z "$LINE" ] && exit 0
ID="${LINE%%	*}"
[ -n "$CURRENT" ] && [ "$ID" = "$CURRENT" ] && exit 0

exec "$AGENT_BIN" goal set-blocker-current --by="$ID" --window="$WINDOW"
