# Hash-map lookup pattern: third application (First Unique Character)

The learner applied the hash-map lookup pattern to First Unique Character in a String (problem 387) with light coaching. Submitted and accepted (30 ms, top 97%, 19.8 MB). Used `Counter(s)` - a dict subclass - for the first time, recognising it as the hash-map family when the stored value is a count rather than a bool or index.

**Evidence:** built the count dict in one call (`Counter(s)`), then a second pass over `counts.items()` returning the index of the first char with count 1. Identified that `Counter` preserves insertion order, so the first `count == 1` hit is the first unique in string order. Hit two bugs and self-corrected both: (1) `Counter(s) = counts` written backwards (assignment LHS/RHS); (2) `for value, count in counts` without `.items()` (dict iteration yields keys only).

**Implications / ZPD signal:**
- The "stored value changes between problems" generalisation is landing: bool (contains-duplicate), index (two-sum), count (first-unique). The family shape is now durable.
- `Counter` and `.items()` are new syntax - routed through the python-syntax lesson series if revisited. The dict-iteration-yields-keys-only gotcha is worth a short callout in the next python-syntax lesson.
- Space complexity was mis-stated as O(1) - the learner may be reasoning "the dict is fixed-size because 26 letters." That is true for this problem's constraint (lowercase only) but not the general case. Drill the distinction: input-bound space (O(n) general) vs alphabet-bound space (O(1) when the key universe is fixed and small).
- Time complexity was correctly stated as O(n) on prompt. The per-op/whole-solution confusion did not recur - the prompt is no longer needed.
