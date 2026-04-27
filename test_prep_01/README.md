# Mock Test 01

Target time: 4 hours.

This is your first full mock contest. It stays close to the most likely first-round patterns: arrays, strings, sorting, hash maps, and window-based problems.

## Start Here

1. Set a `4-hour` timer.
2. Solve tasks `A`, `B`, `C`, then `D`.
3. Write solutions only in:
   - `test_prep_01/Sources/test_prep_01_a/main.swift`
   - `test_prep_01/Sources/test_prep_01_b/main.swift`
   - `test_prep_01/Sources/test_prep_01_c/main.swift`
   - `test_prep_01/Sources/test_prep_01_d/main.swift`
4. Run each task with `swift run test_prep_01_a` and so on.
5. After each task, say the time complexity out loud.

## Finish Here

1. Check your code on the sample cases from this file.
2. Write down which pattern each task used.
3. Note which task took the most time.

## Task A. Unique Notifications

You are given a sequence of notification IDs. Find the length of the longest contiguous segment in which all IDs are distinct.

Input:

- `values`: notification IDs (`1 <= values.count <= 200000`, each `1 <= values[i] <= 10^9`).

Output:

- Return the maximum length of a contiguous segment with all distinct values.

Example:

```swift
Solution.solve(values: [1, 2, 1, 3, 4, 3, 5, 6])
// 4
```

Why: The longest valid segment is `[4, 3, 5, 6]`, which has length `4` and no repeated IDs.

If this is new:

- This is a `sliding window` problem.
- A sliding window means you keep two pointers, `left` and `right`, for a current contiguous segment.
- You expand `right` step by step.
- If the window becomes invalid, move `left` until it becomes valid again.
- Here the window is valid when every value appears at most once.
- A `Dictionary<Int, Int>` storing the last index of each value is the standard trick.

## Task B. Shortest Sync

You are given an array of positive integers. Find the length of the shortest contiguous subarray whose sum is at least `target`.

If no such subarray exists, return `-1`.

Input:

- `values`: positive integers (`1 <= values.count <= 200000`, each `1 <= values[i] <= 10^9`).
- `target`: required minimum sum (`1 <= target <= 10^18`).

Output:

- Return the minimum length of a contiguous subarray whose sum is at least `target`, or `-1` if none exists.

Example:

```swift
Solution.solve(values: [5, 1, 3, 5, 10, 7, 4, 9], target: 15)
// 2
```

Why: The subarray `[10, 7]` already has sum `17`, so length `2` is enough, and no length-`1` subarray reaches `15`.

If this is new:

- Because all numbers are `positive`, the window sum only grows when `right` moves and only shrinks when `left` moves.
- That makes another sliding window possible.
- Use `Int64` for the sum because the total can exceed `Int32`.

## Task C. Merged Feeds

Two sorted feeds are merged on the server. You need the sorted intersection with multiplicities.

If a value appears `c1` times in the first array and `c2` times in the second array, it must appear `min(c1, c2)` times in the answer.

Input:

- `first`: integers in nondecreasing order (`1 <= first.count <= 200000`).
- `second`: integers in nondecreasing order (`1 <= second.count <= 200000`).

Output:

- Return the intersection in nondecreasing order.
- If it is empty, return `[]`.

Example:

```swift
Solution.solve(first: [1, 2, 2, 5, 9], second: [2, 2, 2, 5, 8, 9])
// [2, 2, 5, 9]
```

Why: The value `2` appears twice in both arrays, while `5` and `9` appear once in both, so the intersection is `[2, 2, 5, 9]`.

If this is new:

- This is the `two pointers on sorted arrays` pattern.
- Keep one pointer in each array.
- Move the pointer pointing to the smaller value.
- When values match, append and move both.

## Task D. Window Peaks

For every contiguous subarray of length `windowSize`, return its maximum element.

Input:

- `values`: integers (`1 <= values.count <= 200000`, each `-10^9 <= values[i] <= 10^9`).
- `windowSize`: window length (`1 <= windowSize <= values.count`).

Output:

- Return an array containing the maximum value of each window, from left to right.

Example:

```swift
Solution.solve(values: [1, 3, -1, -3, 5, 3, 6, 7], windowSize: 3)
// [3, 3, 5, 5, 6, 7]
```

Why: The windows are `[1, 3, -1]`, `[3, -1, -3]`, `[-1, -3, 5]`, `[-3, 5, 3]`, `[5, 3, 6]`, and `[3, 6, 7]`, whose maximums are `[3, 3, 5, 5, 6, 7]`.

If this is new:

- A `monotonic deque` stores candidate indices for the maximum.
- Keep indices in decreasing order of their values.
- Remove indices that are outside the current window.
- The front of the deque is always the maximum.
- You can implement this in Swift using an array plus a `head` index.
