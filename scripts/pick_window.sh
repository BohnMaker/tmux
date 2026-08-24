#!/usr/bin/env bash
# Session/window picker bound to prefix-W.
# choose-tree keys are hardcoded in tmux, so this provides a neui-style
# (u=up / e=down) alternative via fzf in a display-popup.
set -euo pipefail

client="${1:-}"

RESULT_FILE="$(mktemp "${TMPDIR:-/tmp}/win-pick.XXXXXX")"
trap 'rm -f "$RESULT_FILE"' EXIT

if [ -n "$client" ]; then
  tmux display-popup -E -c "$client" -w 70% -h 55% \
    "tmux list-windows -a -F '#{session_name}:#{window_index} #{window_name}' | fzf --bind='u:up,e:down' --prompt='window> ' --height=100% --reverse --ansi > '$RESULT_FILE'" || true
else
  tmux display-popup -E -w 70% -h 55% \
    "tmux list-windows -a -F '#{session_name}:#{window_index} #{window_name}' | fzf --bind='u:up,e:down' --prompt='window> ' --height=100% --reverse --ansi > '$RESULT_FILE'" || true
fi

LINE="$(cat "$RESULT_FILE" 2>/dev/null || true)"
[ -z "$LINE" ] && exit 0

TARGET="${LINE%% *}"
SESSION="${TARGET%%:*}"
WINDEX="${TARGET##*:}"

if [ -n "$client" ]; then
  tmux switch-client -c "$client" -t "$SESSION" \; select-window -t "$SESSION:$WINDEX"
else
  tmux switch-client -t "$SESSION" \; select-window -t "$SESSION:$WINDEX"
fi
