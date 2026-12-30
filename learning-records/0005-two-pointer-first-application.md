# Two-pointer pattern: first application (Two Sum II)

The learner applied the two-pointer (inward) pattern to Two Sum II - Input Array Is Sorted (problem 167) with heavy coaching. Submitted and accepted (3 ms, 20.5 MB, top 80%).

**Evidence:** eventually produced a working two-pointer loop (left/right from opposite ends, `while left < right`, compare sum to target, move the pointer that fixes the gap, return `[left+1, right+1]`). Identified "two pointers" as the pattern name and "non-decreasing" (sorted) as the signal to choose it over a hash map. Correctly stated O(1) space on first prompt.

**Coaching required (significant):**
- Initial attempt split logic into a separate `isTarget` method that returned `[]` on no-match - the learner smelled this ("why return list if not equal") but needed the prompt to inline the comparison instead.
- `while left > right` - reversed loop condition; fixed by prompt to "converge" language.
- `return [numbers[left]+1, numbers[right]+1]` - added 1 to *values* not *indices*; fixed after the 1-indexing explanation.
- Move condition was unconditional (`left += 1` always) - the if/elif/else that moves the correct pointer was missing; built via coaching.
- Struggled with helper-function design: why returning [] forces caller to check, and why inlining is cleaner. This is a general "when to extract a function" design sense, not pattern-specific.
- Multiple helix/editor questions (yank vs cut, paste behavior, undo/redo) - syntax/tool discovery, not algorithm.

**Implications / ZPD signal:**
- Pattern naming is now fast ("two pointers" immediately) - improvement over the hash-map family where naming lagged implementation. The lesson 0002 framing may have helped.
- Complexity reasoning improved: stated O(1) space correctly and immediately. Time was stated as "O(n/2)" - the instinct is right (roughly half the pairs) but Big O drops constants, so drill: Big O is an *asymptotic* bound, constant factors disappear. O(n/2) = O(n).
- The "extract a helper that returns a sentinel" anti-pattern surfaced for the first time. This is a design instinct worth tracking - it will recur. Coach toward "return only when you have the answer; otherwise keep looping" on future problems.
- The second signal ("constant extra space" constraint) was not named unprompted. Coach reading constraints as signals, not just requirements, on the next problem.
- The learner benefits from writing the loop body first (the if/elif/else skeleton) before the helper-function temptation takes hold. Future coaching: "sketch the loop body, then tell me if you still need a helper."
