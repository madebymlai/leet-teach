#!/usr/bin/env bash
# Tests for scripts/leet-config.sh (append_managed_block).
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=test-support.sh
source "$DIR/test-support.sh"
# shellcheck source=leet-config.sh
source "$DIR/leet-config.sh"

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

render_snippet() {
    echo ""
    echo "# my-snippet"
    echo "set -g mouse on"
}

# --- append_managed_block ---

new_file="$TMP/new.conf"
assert_succeeds "append_managed_block writes the snippet to a new file" append_managed_block "$new_file" "set -g mouse on" render_snippet
assert_fails "append_managed_block reports a skip when the sentinel is present" append_managed_block "$new_file" "set -g mouse on" render_snippet
assert_eq "append_managed_block leaves a file with the sentinel unchanged" "$(grep -c "set -g mouse on" "$new_file")" "1"

existing="$TMP/user.conf"
printf 'set -g prefix C-a\n' > "$existing"
append_managed_block "$existing" "set -g mouse on" render_snippet
assert_eq "append_managed_block keeps the user's prior content" "$(head -n 1 "$existing")" "set -g prefix C-a"
assert_eq "append_managed_block adds the snippet after it" "$(grep -c "set -g mouse on" "$existing")" "1"

finish
