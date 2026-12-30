"""Generic Python pattern library for DSA review.

Each section pairs a short idea preamble with clean, idiomatic Python and
concise inline comments explaining how the mechanism works. Keep this file
closed during active solves and mock interviews; use it for quick review
between sessions.
"""

from collections import Counter


# === Hash-Map Lookup ===

def hash_map_lookup(nums: list[int], target: int) -> list[int]:
    """Trade O(n) space to replace a nested search with one O(n) pass.

    Fits when each element needs a partner, complement, or prior occurrence.
    Store each seen item keyed by the exact value future iterations query for,
    checking for the match before recording the current item.
    """
    seen: dict[int, int] = {}  # value -> index (keyed by what we query)

    for i, x in enumerate(nums):  # unpack (index, value) in one pass
        complement = target - x
        if complement in seen:  # O(1) membership test on dict keys
            return [seen[complement], i]
        seen[x] = i  # insert after lookup so x does not pair with itself

    return []


def frequency_count(s: str) -> int:
    """Count occurrences in one pass, then inspect items in original order.

    Fits when membership alone is not enough and you need how many times each
    element appears. Python dicts and Counter preserve insertion order, so a
    second linear pass reads distinct keys in order of first appearance.
    """
    counts = Counter(s)  # builds {char: frequency} in O(n)

    for i, ch in enumerate(s):
        if counts[ch] == 1:  # O(1) frequency lookup by character
            return i

    return -1


# === Two Pointers (Inward) ===

def two_pointers_sorted_pair(nums: list[int], target: int) -> list[int]:
    """Walk two pointers inward from both ends in O(n) time and O(1) space.

    Fits sorted sequences where a pair must hit a target sum or relation.
    Compare the current pair to the target and advance whichever pointer moves
    the sum in the needed direction; stop once the pointers meet.
    """
    left, right = 0, len(nums) - 1  # start at opposite ends

    while left < right:  # strict < keeps two distinct elements
        total = nums[left] + nums[right]
        if total == target:
            return [left, right]
        elif total < target:
            left += 1  # sum too small: advance toward larger values
        else:
            right -= 1  # sum too large: step back toward smaller values

    return []


def two_pointers_optimize(heights: list[int]) -> int:
    """Shrink a pair range inward while maximizing a bottlenecked metric.

    Fits when a pair's score depends on width and the smaller of two endpoints.
    Because width always decreases, moving the shorter side is the only move
    that can raise the limiting height and beat the current best score.
    """
    left, right = 0, len(heights) - 1
    best = 0

    while left < right:
        width = right - left
        limiting = min(heights[left], heights[right])
        area = width * limiting  # compute once per step
        if area > best:
            best = area

        if heights[left] < heights[right]:
            left += 1  # discard shorter left wall
        else:
            right -= 1  # covers both right < left and equal heights

    return best
