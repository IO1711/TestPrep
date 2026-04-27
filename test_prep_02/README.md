# Mock Test 02

Target time: 4 hours.

This mock stays in the likely first-round zone but leans harder into strings and frequency counting.

## Start Here

1. Set a `4-hour` timer.
2. Solve tasks `A-D` in order.
3. Use only these files:
   - `test_prep_02/Sources/test_prep_02_a/main.swift`
   - `test_prep_02/Sources/test_prep_02_b/main.swift`
   - `test_prep_02/Sources/test_prep_02_c/main.swift`
   - `test_prep_02/Sources/test_prep_02_d/main.swift`
4. When blocked for more than 15 minutes, read the `If this is new` section and keep moving.

## Finish Here

1. Re-run the samples.
2. Note which tasks used fixed-size windows and which used dynamic windows.

## Task A. Almost Uniform Title

You are given an uppercase English string `text`. In one move you may replace one character with any other uppercase English character. You may perform at most `maxChanges` moves.

Find the maximum length of a substring that can be turned into one repeated character.

Input:

- `text`: uppercase English string (`1 <= text.count <= 200000`).
- `maxChanges`: maximum number of allowed replacements (`0 <= maxChanges <= text.count`).

Output:

- Return the maximum possible length.

Example:

```swift
Solution.solve(text: "AABABBA", maxChanges: 1)
// 4
```

Why: The substring `"AABA"` can become `"AAAA"` after changing its only `B`, so length `4` is achievable.

If this is new:

- The trick is to keep a sliding window and track the most frequent character inside it.
- If `windowLength - maxFrequency <= maxChanges`, the window is fixable.
- Because the alphabet is only uppercase English letters, a small frequency array is enough.

## Task B. Minimum Cover

You are given two lowercase English strings `source` and `target`.

Find the shortest substring of `source` that contains all characters of `target` with multiplicities.

If several answers have the same minimum length, return the leftmost one.
If no such substring exists, return `nil`.

Input:

- `source`: lowercase English string (`1 <= source.count <= 200000`).
- `target`: lowercase English string (`1 <= target.count <= 200000`).

Output:

- Return the 1-based bounds of the chosen substring as `(left: Int, right: Int)?`.
- Return `nil` if no such substring exists.

Example:

```swift
Solution.solve(source: "abbcbcba", target: "abc")
// Optional((left: 6, right: 8))
```

Why: The substring `"cba"` at positions `6...8` contains `a`, `b`, and `c`, and no shorter substring can contain all three letters.

If this is new:

- This is a `covering window` problem.
- Count what `target` requires.
- Move `right` until the window covers all needed characters.
- Then move `left` while the window stays valid, trying to shrink it.

## Task C. Anagram Windows

Count how many substrings of `source` are permutations of string `target`.

Input:

- `source`: lowercase English string (`1 <= source.count <= 200000`).
- `target`: lowercase English string (`1 <= target.count <= 200000`).

Output:

- Return the number of windows in `source` that are an anagram of `target`.

Example:

```swift
Solution.solve(source: "cbaebabacd", target: "abc")
// 2
```

Why: The substrings `"cba"` and `"bac"` are both permutations of `"abc"`, so the count is `2`.

If this is new:

- This is a `fixed-size sliding window`.
- The window size is always `target.count`.
- Keep frequency counts for `target` and for the current window in `source`.
- When the window moves by one step, remove the left character and add the new right character.

## Task D. Two-Topic Feed

You are given a sequence of topic IDs. Find the maximum length of a contiguous segment that contains at most two distinct topic IDs.

Input:

- `values`: topic IDs (`1 <= values.count <= 200000`, each `1 <= values[i] <= 10^9`).

Output:

- Return the maximum valid length.

Example:

```swift
Solution.solve(values: [1, 2, 1, 2, 3, 2, 2])
// 4
```

Why: The segment `[1, 2, 1, 2]` has length `4` and uses only the two topic IDs `1` and `2`.

If this is new:

- This is another dynamic sliding window.
- Keep counts of values inside the window using a dictionary.
- If the number of distinct values becomes `3`, move `left` until it becomes `2` again.
