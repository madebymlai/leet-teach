# Teaching Gaps and Knowledge Base (`kb/`)

Reach this branch when coaching hits a genuine knowledge gap (unseen algorithmic concept, recurring misconception, or unfamiliar Python syntax/stdlib) or when a pattern or concept has been earned and belongs in `kb/`.

## Pedagogy: knowledge vs skills

Separate knowledge acquisition from skill building. For acquiring new knowledge (concepts and syntax), difficulty is the enemy: keep explanations short, concrete, and inside working memory, presenting one idea at a time (concrete example -> core invariant -> immediate check). Once the idea lands, switch immediately to effortful retrieval (a quick in-chat recall question or a 5-line Python snippet run in the terminal) to build storage strength.

Default to terminal-native teaching in chat plus short Python checks. Create an HTML visualization only if the learner explicitly asks for one on a visual-heavy structure (such as trees, graphs, or 2D DP). Only cite external URLs you have actually opened in the current session. Avoid em dashes in reference text; use plain hyphens.

## Cohesive `kb/` knowledge base

`kb/` holds two declared categories, openable in the same Helix tmux pane via `leet-edit kb/concepts.md kb/patterns.py`. Keep both closed during active solves and mocks, and grow them strictly from demonstrated understanding (evidence, not coverage):

### 1. `kb/concepts.md` (the "why", exam and interview theory)

Explains *why* an idea, bound, or invariant holds so the learner can defend it on an exam or interview. Every entry follows this exact template:

- Heading: `## <Concept Name>`
- `**Idea:**` 1 to 2 sentences explaining what the concept is in plain language.
- `**Why it holds:**` 2 to 4 sentences giving the underlying mechanism or proof intuition.
- `**In practice:**` 1 concrete example grounded in a problem the learner has solved.

Keep entries positive and explanatory; revise an entry in place when understanding deepens.

### 2. `kb/patterns.py` (executable generic Python pattern library)

Holds clean, generic, valid Python functions (validated with `python3 -m py_compile kb/patterns.py`) organized into clear `# === <Pattern Name> ===` sections. Write each pattern as if reading it for the first time:

- Opening docstring of 3 to 4 lines capturing the *idea* in plain language: when the pattern fits (problem signal) and what invariant makes it work.
- Clean idiomatic Python using real stdlib syntax (teaching both structure and syntax together in context).
- Spare, dry inline comments along the code explaining *what each step achieves* (why the order or branch works), written positively around the mechanism rather than as a list of "don't do X" warnings.

Add a new pattern section only after the learner has worked through it and understood its invariant.
