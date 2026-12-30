#!/usr/bin/env bash
# leet-config.sh — idempotent snippet appender for user-owned config files
# (such as ~/.tmux.conf). Silent (returns 0=written, 1=skipped); callers own
# messaging. Sourced by setup.sh; covered by leet-config_test.sh.

# append_managed_block <path> <sentinel> <render_fn> — contribute a snippet to the
# user's file. <render_fn> emits the snippet (which must contain <sentinel>) on stdout.
# Skips and returns 1 when <path> already contains <sentinel>; otherwise appends the
# snippet (creating <path> if absent) and returns 0.
append_managed_block() {
    local path="$1" sentinel="$2" render="$3"
    grep -qF "$sentinel" "$path" 2>/dev/null && return 1
    "$render" >> "$path"
}
