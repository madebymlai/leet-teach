---
name: leet-teach
description: Coach LeetCode DSA practice with leetgo, blind Helix, and beads state. Triggers when starting a practice or review session, coaching a solve, authoring a DSA or syntax lesson, or running a mock interview.
---

Personal DSA coaching workflow grounded in `MISSION.md`, backed by `leetgo` (scaffolding, local tests, submission), blind Helix (`solution.py` and `question.md` tabs, no LSP/autocomplete), and `.beads/` (curriculum graph, spaced repetition, attempt history, ZPD signals).

## Branch references

- [`BEADS.md`](BEADS.md) - State schema, mastery transitions, `--defer` schedule, and `bd remember` keys. Read at session open and debrief.
- [`LESSON.md`](LESSON.md) - Authoring tight HTML lessons in `lessons/`, reusable components in `assets/`, `reference/` sheets, and `GLOSSARY.md`. Read only when a concept or syntax gap triggers a lesson or term promotion.
- [`MOCK.md`](MOCK.md) - Timed mock interview protocol, scoring rubric, and debrief. Read only when the user asks for a mock interview.

## Solve loop

1. Open session: run `bd prime` and `bd ready --json` per [`BEADS.md`](BEADS.md), prioritizing due reviews before unseen problems in unlocked patterns. Open the chosen problem with `leetgo pick <slug>` (for a due review, move or reset the prior solution so the learner starts blank). Done when one problem is chosen and open in blind Helix.
2. Plan gate: before the learner edits code, ask them to commit from memory to the pattern name, core approach, and expected time and space complexity. Confirm only after they commit. Done when all three are stated.
3. Blind solve: the learner writes every line in blind Helix (`solution.py` and `question.md`). Make one coaching move per turn matched to their last answer, keeping your turn no longer than theirs and keeping the machinery invisible: start with a pump ("What are you thinking?", "What else?"), step to a hint (a question pointing at the gap), or a prompt (elicit one missing word or step). Never write solution code or a pseudocode skeleton; if they stall, decompose into a smaller sub-question or pause the solve to run [`LESSON.md`](LESSON.md) for an unseen concept. Syntax and stdlib gaps are knowledge acquisition, not the puzzle: name the idiom or signature directly once and route recurring traps through [`LESSON.md`](LESSON.md). Done when the learner declares the code ready to verify.
4. Dry-run gate: before running any test command, have the learner trace their code line-by-line on one normal example and one edge case using the pattern's trace view (step table for hash map, `L`/`R` indices for two pointers, `[ ]` bounds for sliding window, stack or queue state for DFS/BFS, row-by-row table for DP), fixing any defect they discover. Done when both traces complete with no unresolved defects.
5. Verify and submit: run `leetgo test last -L` (fall back to `leetgo test last` for languages without local testing). On failure, have the learner diagnose the failing input by reasoning rather than guessing edits. Run `leetgo submit last` once local tests pass. Done when the judge returns Accepted.
6. Debrief and schedule: ask the learner to state total time and space complexity (whole solution, constants dropped, alphabet vs input bounds distinguished) and answer one "Why not X?" probe against an obvious alternative, then show one alternative approach. Record the attempt, mastery transition, next `--defer` date, and any new ZPD signal in `bd` per [`BEADS.md`](BEADS.md), and promote any newly fluent term to `GLOSSARY.md` per [`LESSON.md`](LESSON.md). Done when `bd` state and scheduling are updated.

## Active-recall reviews

On a due review surfaced by `bd ready`, require fresh derivation from memory rather than reading old code, or open with an invariant probe ("Why does moving the taller pointer fail?") before coding.

Grade mastery strictly on independent recall and verification under interview constraints; familiarity with old code does not advance the interval.
