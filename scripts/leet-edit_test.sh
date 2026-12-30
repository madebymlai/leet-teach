#!/usr/bin/env bash
# End-to-end seam tests for scripts/leet-edit using fake tmux/hx binaries on PATH.
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="$(cd "$DIR/.." && pwd)"
# shellcheck source=test-support.sh
source "$DIR/test-support.sh"

LEET_EDIT="$DIR/leet-edit"
EXPECTED_CONFIG="$REPO/config/helix-blind.toml"

setup_fakes() {
    TMP=$(mktemp -d)
    LOG="$TMP/calls.log"
    : > "$LOG"
    cat > "$TMP/hx" <<'EOF'
#!/usr/bin/env bash
printf 'hx' >> "$FAKE_LOG"
for arg in "$@"; do
    printf '|%s' "$arg" >> "$FAKE_LOG"
done
printf '\n' >> "$FAKE_LOG"
EOF
    cat > "$TMP/tmux" <<'EOF'
#!/usr/bin/env bash
printf 'tmux' >> "$FAKE_LOG"
for arg in "$@"; do
    printf '|%s' "$arg" >> "$FAKE_LOG"
done
printf '\n' >> "$FAKE_LOG"
case "${1:-}" in
    display-message)
        printf '%s\n' "${FAKE_SESSION:-dev}"
        ;;
    show-options)
        if [ -n "${FAKE_STORED_PANE:-}" ]; then
            printf '%s\n' "$FAKE_STORED_PANE"
        else
            exit 1
        fi
        ;;
    list-panes)
        printf '%s\n' "${FAKE_ALIVE_PANES:-}"
        ;;
    split-window)
        printf '%s\n' "${FAKE_NEW_PANE:-%99}"
        ;;
esac
EOF
    chmod +x "$TMP/hx" "$TMP/tmux"
}

teardown_fakes() {
    rm -rf "$TMP"
}

# 1. Zero arguments fails cleanly
setup_fakes
assert_fails "zero args fails" env PATH="$TMP:$PATH" FAKE_LOG="$LOG" TMUX="" "$LEET_EDIT"
teardown_fakes

# 2. Outside tmux runs hx directly with blind config and preserves spaces in paths
setup_fakes
assert_succeeds "outside tmux runs hx" env PATH="$TMP:$PATH" FAKE_LOG="$LOG" TMUX="" "$LEET_EDIT" "/tmp/two sum/solution.py" "/tmp/two sum/question.md"
assert_eq "outside tmux exact hx argv" "$(cat "$LOG")" "hx|-c|$EXPECTED_CONFIG|/tmp/two sum/solution.py|/tmp/two sum/question.md"
teardown_fakes

# 3. Inside tmux with no stored pane splits window and records @leet_edit_pane
setup_fakes
assert_succeeds "no stored pane splits" env PATH="$TMP:$PATH" FAKE_LOG="$LOG" TMUX="/tmp/tmux-1000/default,1,0" FAKE_SESSION="study" FAKE_STORED_PANE="" FAKE_ALIVE_PANES="%1" FAKE_NEW_PANE="%42" "$LEET_EDIT" "solution.py" "question.md"
assert_eq "split-window invocation" "$(grep '^tmux|split-window' "$LOG")" "tmux|split-window|-h|-P|-F|#{pane_id}|--|hx|-c|$EXPECTED_CONFIG|solution.py|question.md"
assert_eq "set-option stores new pane" "$(grep '^tmux|set-option' "$LOG")" "tmux|set-option|-t|study|@leet_edit_pane|%42"
assert_eq "no respawn when creating" "$(grep -c '^tmux|respawn-pane' "$LOG" || true)" "0"
teardown_fakes

# 4. Inside tmux with dead stored pane splits a fresh pane and overwrites @leet_edit_pane
setup_fakes
assert_succeeds "dead stored pane splits" env PATH="$TMP:$PATH" FAKE_LOG="$LOG" TMUX="/tmp/tmux-1000/default,1,0" FAKE_SESSION="study" FAKE_STORED_PANE="%7" FAKE_ALIVE_PANES="%1" FAKE_NEW_PANE="%55" "$LEET_EDIT" "solution.py"
assert_eq "dead pane uses split-window" "$(grep '^tmux|split-window' "$LOG")" "tmux|split-window|-h|-P|-F|#{pane_id}|--|hx|-c|$EXPECTED_CONFIG|solution.py"
assert_eq "dead pane updates @leet_edit_pane" "$(grep '^tmux|set-option' "$LOG")" "tmux|set-option|-t|study|@leet_edit_pane|%55"
teardown_fakes

# 5. Inside tmux with alive stored pane uses atomic respawn-pane -k (no split, no send-keys)
setup_fakes
assert_succeeds "alive stored pane respawns" env PATH="$TMP:$PATH" FAKE_LOG="$LOG" TMUX="/tmp/tmux-1000/default,1,0" FAKE_SESSION="study" FAKE_STORED_PANE="%42" FAKE_ALIVE_PANES=$'%1\n%42' "$LEET_EDIT" "solution.py" "question.md"
assert_eq "alive pane uses respawn-pane -k" "$(grep '^tmux|respawn-pane' "$LOG")" "tmux|respawn-pane|-k|-t|%42|--|hx|-c|$EXPECTED_CONFIG|solution.py|question.md"
assert_eq "alive pane does not split" "$(grep -c '^tmux|split-window' "$LOG" || true)" "0"
assert_eq "alive pane never uses send-keys" "$(grep -c '^tmux|send-keys' "$LOG" || true)" "0"
teardown_fakes

finish
