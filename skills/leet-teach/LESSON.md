# Lessons, Reference, and Glossary

Reach this branch only when coaching hits a genuine knowledge gap (unseen algorithmic concept, recurring misconception, or unfamiliar Python syntax/stdlib) or when a term is ready for `GLOSSARY.md`. Do not write lessons for solved puzzles the learner already understands.

## Learning principles

Separate fluency strength (in-the-moment recognition) from storage strength (long-term retrieval). Use clear, low-friction explanations to build initial understanding, then immediately test with effortful retrieval (short quizzes or concrete trace questions) to build storage strength.

No em dashes in lesson, reference, or glossary text; use plain hyphens.

## Authoring a lesson

Create one tightly scoped, self-contained HTML file grounded in `MISSION.md` and inside the learner's ZPD:
- Pattern lessons live in `lessons/NNNN-<dash-case-pattern>.html` (4-digit counter) and teach the *pattern family* (with a problem only as the worked example, never as the topic).
- Python syntax lessons live in `lessons/python-syntax/NN-<dash-case-topic>.html` (2-digit counter).

Every lesson must:
- Stay short enough to finish in one sitting (respect working memory) and deliver one tangible win.
- Link `./assets/styles.css` (or `../assets/styles.css` from `lessons/python-syntax/`) and reuse existing components in `assets/`. Extract any new reusable widget into `assets/` rather than duplicating inline code across lessons.
- Link to relevant sibling lessons, `reference/` sheets, and `GLOSSARY.md` terms (always adhering to canonical glossary terminology).
- Cite one high-trust primary external resource for deeper reading.
- Include equal-length quiz options (no formatting giveaways) and a closing prompt inviting follow-up questions.
- Open the file for the learner if a local opener is available, or give the exact path.

## Reference sheets

Compress durable, frequently looked-up syntax and traps into `reference/` (for example `reference/python-leetcode-syntax.html`). Update existing reference sheets in place when a new syntax idiom or recurring trap (such as shadowing built-ins or dict iteration) surfaces, rather than creating fragmented files.

## Glossary (`GLOSSARY.md`)

Promote a term to `GLOSSARY.md` only after the learner demonstrates accurate use of it (the glossary records mastered vocabulary, not unread definitions). Keep each definition to 1 or 2 sentences stating what the term is, list aliases to avoid (`_Avoid_: ...`), and revise in place as understanding deepens.
