#!/usr/bin/env bash
# Fuzzy goal picker for the focused window's thread.
# Bound to tmux prefix-g.
#
# Runs fzf inside a display-popup (which provides a TTY; run-shell does not).
# Enter on an existing goal sets it; Enter on "__new__" prompts for a title;
# Enter with a typed query and no selection uses the query as the new title.
set -euo pipefail

AGENT_BIN="$HOME/.config/agent-tracker/bin/agent"
WINDOW="$(tmux display-message -p '#{window_id}' 2>/dev/null || true)"

RESULT_FILE="$(mktemp "${TMPDIR:-/tmp}/goal-pick.XXXXXX")"
trap 'rm -f "$RESULT_FILE"' EXIT

tmux display-popup -E -w 78% -h 40% \
  "$AGENT_BIN goal pick goals | fzf --bind='enter:accept-or-print-query' --prompt='goal> ' --height=100% --reverse --ansi > '$RESULT_FILE'" || true

LINE="$(cat "$RESULT_FILE" 2>/dev/null || true)"
[ -z "$LINE" ] && exit 0

if [[ "$LINE" == *$'\t'* ]]; then
  ID="${LINE%%	*}"
  if [ "$ID" = "__new__" ]; then
    exec tmux command-prompt -p "New goal title:" \
      "run-shell \"NEWID=\$($AGENT_BIN goal add-goal --title '%%'); $AGENT_BIN goal set-goal-current --goal=\$NEWID --window=$WINDOW\""
  fi
  exec "$AGENT_BIN" goal set-goal-current --goal="$ID" --window="$WINDOW"
fi

exec tmux command-prompt -p "New goal title:" -I "$LINE" \
  "run-shell \"NEWID=\$($AGENT_BIN goal add-goal --title '%%'); $AGENT_BIN goal set-goal-current --goal=\$NEWID --window=$WINDOW\""
