<!-- markdownlint-disable-next-line MD041 -->
<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/assets/banner-dark.svg">
    <source media="(prefers-color-scheme: light)" srcset="docs/assets/banner-light.svg">
    <img src="docs/assets/banner-dark.svg" alt="leet-teach" width="520">
  </picture>
</p>

## Introduction

`leet-teach` is a terminal-first LeetCode DSA coaching workspace built on **`leetgo`**, **blind Helix** (interview-realistic editing with no LSP or autocomplete), **`bd` (beads)** for curriculum and spaced-repetition state, a concise `kb/` knowledge base, and a tailored AI coaching skill ([`skills/leet-teach/`](skills/leet-teach/)).

The previous `leetcode-cli` + MCP + HTML lessons implementation is preserved on the `legacy` branch.

## Components

| Component | Role |
| :--- | :--- |
| **`leetgo`** | Problem scaffolding (`solution.py`, `question.md`, `testcases.txt`), browser cookie auth, local tests (`-L`), and submission |
| **Blind Helix (`config/helix-blind.toml`)** | Isolated interview editor via `scripts/leet-edit`: syntax highlighting, `solution.py` + `question.md` tabs, auto-save on focus loss, no LSP/autocomplete |
| **`bd` (`.beads/`)** | Stealth local state store for pattern epics, dependency unlocking, spaced repetition (`--defer`), attempt comments, and ZPD memories (`bd remember`) |
| **`kb/`** | Cohesive knowledge base: [`concepts.md`](kb/concepts.md) (*why* explanations) and [`patterns.py`](kb/patterns.py) (generic Python patterns with idea preambles and concise inline comments) |
| **`leet-teach` skill** | Tailored DSA coach (`SKILL.md` + `BEADS.md`, `TEACH.md`, `MOCK.md`): plan gate, progressive disclosure coaching, mandatory manual dry-run, interleaving and active-recall reviews, and mock interviews |

## Quick start

```sh
./scripts/setup.sh
```

Sign into `leetcode.com` in Brave or Firefox, then practice with your AI coach or directly from tmux:

```sh
# Pick a problem (opens solution.py + question.md tabs in the right tmux pane)
leetgo pick two-sum

# Run local tests, then submit
leetgo test last -L
leetgo submit last

# Open your knowledge base in the same blind Helix pane (2 tabs)
leet-edit kb/concepts.md kb/patterns.py

# Check due spaced-repetition reviews and unlocked problems
bd ready
```

## Repository layout

| Path | Role |
| :--- | :--- |
| [`leetgo.yaml`](leetgo.yaml) | `leetgo` workspace configuration (`python3`, browser cookies, `leet-edit` launcher) |
| [`config/helix-blind.toml`](config/helix-blind.toml) | Isolated blind Helix config (no LSP/autocomplete, `bufferline`, `auto-save.focus-lost`) |
| [`scripts/`](scripts/) | `setup.sh`, two-state tmux launcher `leet-edit`, tmux config helper, and `*_test.sh` suites |
| [`skills/leet-teach/`](skills/leet-teach/) | Tailored coaching skill (`SKILL.md`, `BEADS.md`, `TEACH.md`, `MOCK.md`) |
| [`kb/`](kb/) | Cohesive DSA knowledge base (`concepts.md`, `patterns.py`) |
| [`MISSION.md`](MISSION.md), [`AGENTS.md`](AGENTS.md) | Learning mission and workspace conventions |

## Verification

```sh
make test
```

Runs [`scripts/run-tests`](scripts/run-tests) across every `scripts/*_test.sh` suite.

<p align="center">
  <a href="https://leetcode.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="docs/assets/leetcode-dark.svg">
      <source media="(prefers-color-scheme: light)" srcset="docs/assets/leetcode-light.svg">
      <img src="docs/assets/leetcode-dark.svg" alt="LeetCode" width="240">
    </picture>
  </a>
</p>
