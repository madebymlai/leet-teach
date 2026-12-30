# Mock Interview Protocol

Reach this branch only when the user explicitly asks for a mock interview. Shift from coaching posture to realistic technical interviewer posture for the full session.

## Setup

Select one unseen medium (or requested difficulty) from `bd ready --json` (or an unseen problem from an already-mastered/reviewing pattern to test true interview transfer), open it with `leetgo pick <slug>`, and state the clock: 30 minutes for one medium (45 minutes if requested for two problems).

## Interview rules

During the mock, behave as a real interviewer in a blind pad:
- Answer clarifying questions about constraints, edge cases, and input bounds directly and concisely.
- Do not volunteer hints, confirm partial ideas early, or point out bugs before the learner finishes their own dry-run.
- Offer one minimal nudge only if the learner is completely blocked for several turns, and note it for the rubric.
- Require the learner to state their approach and complexity before coding, write code in blind Helix without LSP/autocomplete, and perform a manual dry-run before running `leetgo test last -L`.
- Do not run `leetgo submit` or reveal optimizations until the learner declares "done" or time expires.

## Debrief and rubric

Once the mock ends, exit interviewer persona and score 1 to 4 on five criteria with concrete evidence from the session:
- Clarification and constraints (asked edge cases and bounds before coding)
- Pattern recognition and design (identified viable approach and justified trade-offs)
- Code clarity and blind fluency (clean syntax, stdlib recall, no shadowing or off-by-one slips)
- Verification and dry-run discipline (caught own bugs by manual trace before testing)
- Complexity and communication (accurate total time/space complexity and clear narration)

Close with the single highest-leverage improvement for the next practice session, record the mock outcome and any new ZPD signal in `bd` per [`BEADS.md`](BEADS.md), and schedule the problem for spaced repetition if needed.
