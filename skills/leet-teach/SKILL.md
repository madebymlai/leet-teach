---
name: leet-teach
description: Coach LeetCode DSA practice with leetgo, blind Helix, and beads state. Triggers when starting a practice or review session, coaching a solve, teaching a DSA concept or Python syntax gap, updating reference knowledge, or running a mock interview.
---

Personal DSA coaching workflow grounded in `MISSION.md`, backed by `leetgo` (scaffolding, local tests, submission), blind Helix (`solution.py` and `question.md` tabs, no LSP/autocomplete), `.beads/` (curriculum graph, spaced repetition, attempt history, ZPD signals), and `reference/` (`concepts.md`, `patterns.py`).

## Branch references

- [`BEADS.md`](BEADS.md) - Beads state schema, mastery transitions, `--defer` schedule, interleaving selection, and `bd remember` keys. Read at session open and debrief.
- [`TEACH.md`](TEACH.md) - Terminal-first concept/syntax teaching and cohesive format for `reference/concepts.md` and `reference/patterns.py`. Read only when a concept or syntax gap surfaces or a newly earned pattern/concept is ready to add to `reference/`.
- [`MOCK.md`](MOCK.md) - Timed mock interview protocol, scoring rubric, and debrief. Read only when the user asks for a mock interview.

## Solve loop

1. Open session: run `bd prime` and `bd ready --json` per [`BEADS.md`](BEADS.md), prioritizing due reviews and interleaving across unlocked patterns when two or more patterns are active. If a recurring syntax gap is due for a 30-second recall drill from `bd remember`, run it before opening the problem. Open the chosen problem with `leetgo pick <slug>` (for a due review, reset or move the prior solution so the learner starts blank) and keep `reference/` closed. Done when one problem is chosen and open in blind Helix.
2. Plan gate: before the learner edits code, ask them to commit from memory to the pattern name, the problem signal that triggered it, the core approach, and expected time and space complexity. Confirm only after they commit. Done when all four are stated.
3. Blind solve: the learner writes every line in blind Helix (`solution.py` and `question.md`). Apply pedagogical progressive disclosure: make one move per turn matched to their last answer, keeping your turn no longer than theirs and keeping the machinery invisible. Move down the ladder only when the previous level stalls, and fade back toward pumps as fluency grows: pump ("What are you thinking?", "What else?") -> signal nudge (point to a constraint in the statement without naming the pattern) -> invariant nudge (question toward the missing mechanism) -> single-step prompt (elicit one concrete word or step). Never write solution code or a pseudocode skeleton; when narrowing bottoms out at an unseen concept, pause the solve and follow [`TEACH.md`](TEACH.md). For unfamiliar syntax or stdlib, difficulty is the enemy: name the idiom or signature directly once so working memory stays on the algorithm. Done when the learner declares the code ready to verify.
4. Dry-run gate: before running any test command, have the learner trace their code line-by-line on one normal example and one edge case using the pattern's trace view (step table for hash map, `L`/`R` indices for two pointers, `[ ]` bounds for sliding window, stack or queue state for DFS/BFS, row-by-row table for DP), fixing any defect they discover. Done when both traces complete with no unresolved defects.
5. Verify and submit: run `leetgo test last -L` (fall back to `leetgo test last` for languages without local testing). On failure, have the learner diagnose the failing input by reasoning rather than guessing edits. Run `leetgo submit last` once local tests pass. Done when the judge returns Accepted.
6. Debrief and schedule: ask the learner to state total time and space complexity (whole solution, constants dropped, alphabet vs input bounds distinguished) and answer one "Why not X?" probe against an obvious alternative, then show at most one alternative approach. Update `.beads/` per [`BEADS.md`](BEADS.md) (`set-state`, `--defer`, `comment`, `remember`) based strictly on demonstrated evidence, and update `reference/patterns.py` or `reference/concepts.md` per [`TEACH.md`](TEACH.md) only when a new pattern or concept is genuinely earned. Done when `bd` state and scheduling are updated.

## Active-recall reviews

On a due review surfaced by `bd ready`, require fresh derivation from memory rather than reading old code, or open with an invariant probe ("Why does moving the taller pointer fail?") before coding.

Grade mastery strictly on independent recall and verification under interview constraints; familiarity with old code does not advance the interval.
