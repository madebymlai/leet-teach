# Two-pointer pattern: second application (Container With Most Water)

The learner applied the two-pointer (inward) pattern to Container With Most Water (problem 11) with heavy coaching. Submitted and accepted (62 ms, 29.5 MB, top 88% memory).

**Evidence:** produced a working two-pointer loop with correct move condition (move the pointer at the shorter line), area tracking (`max_area`), and the `if area > max_area` guard. Identified "two pointers" as the pattern name. Correctly stated O(n) time and O(1) space on prompt.

**Coaching required (significant):**
- Spurious `_typeshed` auto-import recurred (third time now - first-unique, and twice here). This is a persistent editor/LSP hygiene issue. Worth a note in NOTES.md and possibly a helix config check.
- `right, left = 0, len(height)-1` - swapped names again (same as the Two Sum II attempt). Drill: "left is 0, right is last."
- `max=0` shadowed the built-in `max()` function - learner hit the error, coached to rename to `max_area`.
- Used `max()` instead of `min()` in the area formula - water is limited by the shorter line. Conceptual gap about what the container holds.
- Recomputed area inside the if/else when it was already computed above - redundant; coached to compute once.
- Move condition initially compared `area > max` instead of `height[left]` vs `height[right]` - the rule is "move the shorter pointer," not "move when you found a bigger area."
- Equal-height case (`height[left] == height[right]`) had no branch - infinite loop. Added `else: left+=1`.
- `else` branch skipped the `if area > max_area` check - first test case passed, second (`[1,1]`) returned 0. Fixed by adding the guard to all branches.
- Pattern signal not named unprompted: said "need longest height of both" (the move condition) and "tuple" when asked for the family signal. The signal is "find two elements that optimize something" - the two-pointer family trigger. Coach this explicitly next time.

**Implications / ZPD signal:**
- The move condition for Container (move shorter) is harder than Two Sum II (move based on sum vs target). The learner got there with coaching but did not derive it independently. The "why move the shorter" invariant (moving the taller can only shrink area) is worth a lesson callout - consider adding to lesson 0002 as a worked example or a second quiz.
- Pattern recognition for the *family signal* is still weak: the learner names the pattern once prompted, but does not name what in the problem triggers it. Coach "what in the statement says two pointers?" on every two-pointer problem until this is automatic.
- `max` shadowing and `_typeshed` import are now recurring syntax traps. Add both to the python-syntax reference or a "common traps" section.
- Equal-case handling (the missing `else` for `height[left] == height[right]`) is an edge-case discipline gap. Coach: "after if/elif, always ask: what if neither?" on future problems.
- The learner's instinct to extract helpers (seen on Two Sum II) did not recur here - inlining is landing.
