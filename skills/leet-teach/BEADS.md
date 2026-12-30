# Beads State Model

In this workspace `.beads/` is the single persistent store for operational study state: curriculum progression, problem queue, spaced repetition, attempt history, and ZPD signals. Always run `bd prime --memories-only` at session start (it injects all `bd remember` memories without unrelated global `PRIME.md` handoff boilerplate) and `bd ready --json` to fetch due reviews and unlocked problems.

## Hierarchy and unlocking

Each DSA pattern is an `epic` (for example `Arrays & Hashing`, `Two Pointers`, `Sliding Window`) connected to prerequisites with `--deps blocked-by:<prereq-epic-id>`.

Each problem is a `task` with `--parent <pattern-epic-id>` and metadata fields `slug`, `difficulty`, and `interval` (days as integer). Never attach cross-pattern `blocked-by` dependencies to individual problem tasks; only pattern epics block later pattern epics, so deferred spaced-repetition reviews never stall curriculum unlocking.

Close a pattern epic with `bd close --force <epic-id>` once the learner brings 2 to 3 core problems in that pattern to `reviewing` or `mastered`. Using `--force` closes the epic and unlocks the next pattern epic in `bd ready` while keeping open deferred child problem tasks alive for spaced repetition.

## Mastery state machine and spaced repetition

Track mastery on every problem task with `bd set-state <id> mastery=<state> --reason "<brief reason>"` and schedule the next review with `bd update <id> --defer +<N>d --set-metadata interval=<N>`. Advance mastery only on demonstrated evidence, never on mere exposure.

- `unseen` (initial): no defer date; eligible in `bd ready` as soon as its parent pattern is unlocked.
- `learning`: solved with heavy coaching, hints, or failed a review. Set `--defer +1d` and `interval=1`.
- `reviewing`: solved mostly independently with minor nudges or clean first recall. Advance interval along `3 -> 7 -> 14` days (`--defer +3d`, `+7d`, `+14d`).
- `mastered`: solved independently from scratch after spacing, with clean dry-run and justified complexity. Set `--defer +30d` (`interval=30`); close the task (`bd close`) only after two clean `mastered` recalls or explicit learner decision.

Any failed recall or heavy coaching during a review resets state to `mastery=learning` and `--defer +1d` (`interval=1`).

## Session open selection order

When `bd ready --json` returns candidates, select in this order:
1. Overdue or due reviews (`mastery:learning`, `mastery:reviewing`, or `mastery:mastered` woken by `--defer`).
2. `mastery:unseen` tasks belonging to currently open (unlocked) pattern epics. Once two or more patterns have active tasks, interleave across patterns so the learner must discriminate which pattern applies instead of solving a streak from one bucket.

If no `unseen` tasks remain in an unlocked pattern epic and the pattern needs another problem before closing, create one new `task` under that epic with `bd create` and `bd set-state <id> mastery=unseen`. Maintain the curriculum graph as the learner approaches the end of seeded epics: add the next interview pattern epic or introduce stretch Hards that combine mastered patterns alongside interleaved Mediums and mock interviews.

## Attempt logging and ZPD memories

After every solve or review attempt, append one compact comment with `bd comment <id>` recording: date, duration, coaching level (independent / light / heavy), key defect caught, complexity accuracy, and rating.

Record durable learner preferences, recurring ZPD signals, and short syntax recall targets with `bd remember "<insight>" --key <short-key>` so `bd prime --memories-only` surfaces them automatically on every future session. Update an existing signal in place by reusing its `--key`, and remove resolved signals with `bd forget <key>`.
