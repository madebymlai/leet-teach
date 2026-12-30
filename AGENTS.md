# leet-teach

Terminal-first LeetCode DSA coaching workspace built on `leetgo`, blind Helix (`config/helix-blind.toml` via `scripts/leet-edit`), and `bd` (beads).

## Workspace conventions

- **`bd` is persistent study state here**: unlike general software repos where `bd` is ephemeral handoff state, `.beads/` in this workspace stores the durable DSA curriculum graph, spaced-repetition schedule (`--defer`), attempt history, and ZPD memories (`bd remember`). Run `bd prime --memories-only` at session start.
- **Blind interview editing**: problems open in Helix via `scripts/leet-edit` using `config/helix-blind.toml` (no LSP, no autocomplete, auto-save on focus loss, `solution.py` + `question.md` tabs). Never edit `~/.config/helix/` for this repo.
- **Knowledge base (`kb/`)**: `kb/concepts.md` holds concise *why* explanations; `kb/patterns.py` holds clean generic Python pattern references with idea preambles and concise inline comments. Open both in Helix with `leet-edit kb/concepts.md kb/patterns.py`; keep them closed during active solves and mocks.
- **Coaching skill**: use [`skills/leet-teach/SKILL.md`](skills/leet-teach/SKILL.md) for all LeetCode practice, review, teaching, and mock-interview sessions.
