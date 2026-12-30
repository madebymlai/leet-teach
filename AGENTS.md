# leet-teach

Terminal-first LeetCode DSA coaching workspace built on `leetgo`, blind Helix (`config/helix-blind.toml` via `scripts/leet-edit`), and `bd` (beads).

## Workspace conventions

- **`bd` is persistent study state here**: unlike general software repos where `bd` is ephemeral handoff state, `.beads/` in this workspace stores the durable DSA curriculum graph, spaced-repetition schedule (`--defer`), attempt history, and ZPD memories (`bd remember`). Run `bd prime` at session start.
- **Blind interview editing**: problems open in Helix via `scripts/leet-edit` using `config/helix-blind.toml` (no LSP, no autocomplete, auto-save on focus loss, `solution.py` + `question.md` tabs). Never edit `~/.config/helix/` for this repo.
- **Coaching skill**: use [`skills/leet-teach/SKILL.md`](skills/leet-teach/SKILL.md) for all LeetCode practice, review, lesson, and mock-interview sessions.
