# Core DSA Concepts

Concise explanations of *why* core bounds and invariants hold. Keep closed during active solves and mocks; use for quick conceptual review.

## Big O: Per-Operation vs Whole-Solution Cost

**Idea:** Big O describes how the total number of steps grows with input size `n`, dropping constant factors like `1/2` or `2`.

**Why it holds:** A loop that runs `n` times and does `O(1)` work per iteration performs `n * O(1) = O(n)` total work. Checking roughly half the elements (`n / 2` steps) still doubles when `n` doubles, so asymptotically `O(n / 2) = O(n)`.

**In practice:** In Two Sum, each dictionary lookup is `O(1)`, and performing it across `n` elements makes the whole pass `O(n)`. In Two Sum II, two inward pointers cover at most `n` positions combined, which is `O(n)` time.

## Input-Bound vs Alphabet-Bound Space

**Idea:** Extra space depends on the maximum number of distinct entries a structure can hold, bounded by the smaller of the input size `n` and the size of the key universe.

**Why it holds:** A hash map keyed by arbitrary integers can grow up to `n` distinct entries (`O(n)` space). A frequency map keyed only by lowercase English letters can hold at most 26 entries regardless of how long the string is (`O(1)` with respect to `n`, or `O(k)` where `k` is alphabet size).

**In practice:** Contains Duplicate over arbitrary integers uses `O(n)` space; First Unique Character over lowercase `'a'-'z'` uses `O(1)` space (at most 26 keys), though over arbitrary Unicode characters it becomes `O(n)`.

## Hash-Map Space-Time Tradeoff

**Idea:** A hash map turns a repeated linear scan (`O(n)` per lookup) into an expected `O(1)` direct lookup by indexing previously seen information by the value you will ask about later.

**Why it holds:** Hashing maps a key directly to a bucket index in constant expected time. Storing each element under the exact quantity you query for (value -> index, value -> seen, value -> count) lets one pass answer membership or complement questions immediately instead of rescanning earlier elements.

**In practice:** Two Sum stores `value -> index` so checking `complement in seen` replaces the inner loop, reducing `O(n^2)` time to `O(n)` time at the cost of `O(n)` space.

## Inward Two-Pointers Elimination Invariant

**Idea:** When two pointers start at opposite ends of a sequence, moving the pointer at the limiting side discards every pair involving that endpoint because none of them can improve on the current candidate.

**Why it holds:** On a sorted sum problem, if `nums[left] + nums[right] < target`, increasing `left` is the only move that can raise the sum because `right` is already at the largest remaining value. On Container With Most Water, area is `min(height[left], height[right]) * (right - left)`; moving the taller line shrinks width while height stays capped by the shorter line, so only moving the shorter line can produce a larger area.

**In practice:** Moving one pointer per step eliminates an entire row or column of the `n x n` pair grid at once, finding the optimum in `O(n)` time and `O(1)` extra space.
