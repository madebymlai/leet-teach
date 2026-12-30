#!/usr/bin/env bash
# Idempotent setup for leet-teach: leetgo + blind Helix + tmux + beads + project skill.
set -euo pipefail

export PATH="$HOME/.local/bin:$HOME/go/bin:$PATH"
if command -v go >/dev/null 2>&1; then
    GOPATH_DIR="$(go env GOPATH)"
    export PATH="$GOPATH_DIR/bin:$PATH"
fi

PROJ_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=leet-config.sh
source "$PROJ_DIR/scripts/leet-config.sh"

if [ -t 1 ]; then
    RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'; BLUE='\033[0;34m'; NC='\033[0m'
else
    RED=''; GREEN=''; YELLOW=''; BLUE=''; NC=''
fi

info() { echo -e "${BLUE}[INFO]${NC} $*"; }
ok()   { echo -e "${GREEN}[OK]${NC} $*"; }
warn() { echo -e "${YELLOW}[WARN]${NC} $*"; }
err()  { echo -e "${RED}[ERROR]${NC} $*" >&2; }

check_helix() {
    info "Checking for helix editor..."
    if command -v hx >/dev/null 2>&1; then
        ok "helix found: $(command -v hx)"
        return 0
    fi
    if command -v helix >/dev/null 2>&1; then
        mkdir -p "$HOME/.local/bin" || return 1
        ln -sf "$(command -v helix)" "$HOME/.local/bin/hx" || return 1
        ok "symlinked $HOME/.local/bin/hx -> $(command -v helix)"
        return 0
    fi
    err "helix (hx) not found. Install helix before running setup."
    return 1
}

install_leetgo() {
    info "Checking for leetgo..."
    if ! command -v leetgo >/dev/null 2>&1; then
        if ! command -v go >/dev/null 2>&1; then
            err "go not found. Install Go or download a leetgo release from https://github.com/j178/leetgo/releases"
            return 1
        fi
        info "Installing leetgo via go install..."
        go install github.com/j178/leetgo@latest || return 1
    fi
    local bin
    bin="$(command -v leetgo)" || { err "leetgo not found in PATH after install"; return 1; }
    mkdir -p "$HOME/.local/bin" || return 1
    if [ "$bin" != "$HOME/.local/bin/leetgo" ]; then
        ln -sf "$bin" "$HOME/.local/bin/leetgo" || return 1
    fi
    ok "leetgo ready: $HOME/.local/bin/leetgo"
}

install_leet_edit() {
    info "Installing leet-edit launcher..."
    mkdir -p "$HOME/.local/bin" || return 1
    ln -sf "$PROJ_DIR/scripts/leet-edit" "$HOME/.local/bin/leet-edit" || return 1
    ok "leet-edit symlinked to $HOME/.local/bin/leet-edit"
}

_render_tmux_mouse() {
    echo ""
    echo "# leet-teach: enable mouse"
    echo "set -g mouse on"
}

_render_tmux_panes() {
    echo ""
    echo "# leet-teach: Alt+arrow pane switching"
    echo 'bind -n M-Up select-pane -U'
    echo 'bind -n M-Down select-pane -D'
    echo 'bind -n M-Left select-pane -L'
    echo 'bind -n M-Right select-pane -R'
}

_render_tmux_focus() {
    echo ""
    echo "# leet-teach: focus events for Helix auto-save on focus-lost"
    echo "set -g focus-events on"
}

configure_tmux() {
    info "Configuring tmux..."
    local tmux_conf="$HOME/.tmux.conf"

    if append_managed_block "$tmux_conf" "set -g mouse on" _render_tmux_mouse; then
        ok "tmux mouse enabled"
    else
        info "tmux mouse already enabled"
    fi

    if append_managed_block "$tmux_conf" "# leet-teach: Alt+arrow pane switching" _render_tmux_panes; then
        ok "Alt+arrow pane switching configured"
    else
        info "Alt+arrow pane switching already configured"
    fi

    if append_managed_block "$tmux_conf" "set -g focus-events on" _render_tmux_focus; then
        ok "tmux focus-events enabled"
    else
        info "tmux focus-events already enabled"
    fi

    if [ -n "${TMUX:-}" ]; then
        if tmux source-file "$tmux_conf" 2>/dev/null; then
            ok "tmux config reloaded"
        else
            warn "Could not reload tmux config"
        fi
    fi
}

setup_beads() {
    info "Initializing beads workspace..."
    if ! command -v bd >/dev/null 2>&1; then
        err "bd (beads) not found in PATH"
        return 1
    fi
    if command -v setup-bd >/dev/null 2>&1; then
        setup-bd init "$PROJ_DIR" || return 1
    else
        (cd "$PROJ_DIR" && bd init --init-if-missing --quiet --stealth --skip-hooks --skip-agents --non-interactive) || return 1
    fi
    ok "beads workspace ready in $PROJ_DIR/.beads"
}

seed_curriculum() {
    info "Checking beads curriculum graph..."
    if ! command -v bd >/dev/null 2>&1; then
        err "bd (beads) not found in PATH"
        return 1
    fi
    local existing
    existing="$(cd "$PROJ_DIR" && bd list --type=epic --status=all --json)" || return 1
    if printf '%s' "$existing" | grep -q '"id"'; then
        info "curriculum epics already present, skipping seed"
        return 0
    fi

    # Base 16-pattern interview DAG: "key|title|prereq_keys" (comma-separated, empty for root).
    local -A ids=()
    local -a specs=(
        "hash|Arrays & Hashing|"
        "tp|Two Pointers|hash"
        "stack|Stack|hash"
        "sw|Sliding Window|tp"
        "bs|Binary Search|tp"
        "ll|Linked List|tp"
        "intervals|Intervals|tp"
        "greedy|Greedy|tp"
        "trees|Trees|ll"
        "heap|Heap / Priority Queue|trees"
        "backtrack|Backtracking|trees"
        "tries|Tries|trees"
        "graphs|Graphs|trees"
        "dp|Dynamic Programming|trees"
        "dp2|2-D DP|dp"
        "dsd|Data Structure Design|ll,heap"
    )
    local spec key title prereqs p deps id
    for spec in "${specs[@]}"; do
        IFS='|' read -r key title prereqs <<< "$spec"
        deps=""
        if [ -n "$prereqs" ]; then
            local -a plist=()
            IFS=',' read -ra plist <<< "$prereqs"
            for p in "${plist[@]}"; do
                deps+="${deps:+,}blocked-by:${ids[$p]}"
            done
            id="$(cd "$PROJ_DIR" && bd create "$title" -t epic --deps "$deps" --silent)" || return 1
        else
            id="$(cd "$PROJ_DIR" && bd create "$title" -t epic --silent)" || return 1
        fi
        ids[$key]="$id"
    done
    ok "seeded 16 base curriculum epics"
}

link_skill() {
    info "Linking project-local leet-teach skill..."
    mkdir -p "$PROJ_DIR/.agents/skills" "$PROJ_DIR/.claude/skills" || return 1
    rm -rf "$PROJ_DIR/.agents/skills/teach" "$PROJ_DIR/.claude/skills/teach" || return 1
    rm -rf "$PROJ_DIR/.agents/skills/leet-teach" "$PROJ_DIR/.claude/skills/leet-teach" || return 1
    ln -s "../../skills/leet-teach" "$PROJ_DIR/.agents/skills/leet-teach" || return 1
    ln -s "../../skills/leet-teach" "$PROJ_DIR/.claude/skills/leet-teach" || return 1
    ok "skill linked for .agents/ and .claude/"
}

setup_workspace_dirs() {
    mkdir -p "$PROJ_DIR/kb" || return 1
    ok "workspace directories ready"
}

SETUP_STEPS=(
    "helix:check_helix"
    "leetgo:install_leetgo"
    "leet-edit:install_leet_edit"
    "tmux-config:configure_tmux"
    "beads:setup_beads"
    "curriculum:seed_curriculum"
    "skill:link_skill"
    "workspace:setup_workspace_dirs"
)

run_steps() {
    local -n __out=$1; shift
    local entry label fn
    for entry in "$@"; do
        label=${entry%%:*}
        fn=${entry#*:}
        echo ""
        info "=== Step: $label ==="
        "$fn" || __out+=("$label")
    done
}

main() {
    local failed=()
    run_steps failed "${SETUP_STEPS[@]}"
    echo ""
    if [ ${#failed[@]} -gt 0 ]; then
        warn "Some steps failed: ${failed[*]}"
        return 1
    fi
    ok "Setup complete. Run 'leetgo pick two-sum' or start your AI coach."
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi
