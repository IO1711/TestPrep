# Mock Test 10

Target time: 4 hours.

This is the full dress rehearsal. It mixes several patterns in one contest, which is the closest to a realistic final practice run.

## Start Here

1. Set a `4-hour` timer.
2. Do not open any earlier mock while solving this one.
3. Solve tasks `A-D` in order, but skip and return if one task stalls you for too long.
4. Use the matching solution files under `test_prep_10/Sources/`.

## Finish Here

1. Review your pacing across the four tasks.
2. Write one sentence for each task:
   - the core pattern,
   - the time complexity,
   - the bug that almost happened.

## Task A. Feed Dedup Window

You are given a sequence of event IDs. Find the longest contiguous segment with all distinct values.

Input:

- `values`: event IDs (`1 <= values.count <= 200000`, each `1 <= values[i] <= 10^9`).

Output:

- Return the length of the longest contiguous segment with all distinct values.

Example:

```swift
Solution.solve(values: [1, 2, 3, 1, 2, 4])
// 4
```

Why: The segment `[3, 1, 2, 4]` has length `4` and contains no repeated values.

If this is new:

- This is the sliding-window distinct-values pattern from early mocks.
- Use a dictionary to track the latest index of each value.

## Task B. Exact Budget Count

Count how many contiguous subarrays have sum exactly `target`.

Input:

- `values`: integers (`1 <= values.count <= 200000`, each `-10^9 <= values[i] <= 10^9`).
- `target`: required sum (`-10^18 <= target <= 10^18`).

Output:

- Return the number of contiguous subarrays whose sum is exactly `target`.

Example:

```swift
Solution.solve(values: [1, 2, 1, -1, 0], target: 3)
// 4
```

Why: The valid subarrays are `[1, 2]`, `[2, 1]`, `[1, 2, 1, -1]`, and the whole array `[1, 2, 1, -1, 0]`.

If this is new:

- Use prefix sums and a dictionary of seen prefix counts.
- For each current prefix `p`, earlier prefixes equal to `p - target` complete valid subarrays.

## Task C. City Escape

You are given a grid with `.` for free cells and `#` for walls. Starting from the top-left cell, find the shortest number of moves to reach the bottom-right cell using 4-directional moves.

If impossible, return `-1`.

Input:

- `grid`: strings of equal length made of `.` and `#`, with `1 <= grid.count <= 500` and `1 <= grid[row].count <= 500`.

Output:

- Return the shortest number of moves from the top-left cell to the bottom-right cell, or `-1` if it cannot be reached.

Example:

```swift
Solution.solve(grid: ["....", ".##.", "....", "...#"])
// -1
```

Why: The destination cell is `#`, so it is blocked and cannot be reached at all.

If this is new:

- Because every move costs the same, BFS gives the shortest path.
- Put `(row, column, distance)` into a queue or store distance in a separate array.

## Task D. Shipping Capacity

Packages must be shipped in order within `days` days. Find the minimum ship capacity.

Input:

- `weights`: positive package weights in order (`1 <= weights.count <= 200000`, each `1 <= weights[i] <= 10^9`).
- `days`: number of days available (`1 <= days <= weights.count`).

Output:

- Return the minimum ship capacity.

Example:

```swift
Solution.solve(weights: [3, 2, 2, 4, 1, 4], days: 3)
// 6
```

Why: Capacity `6` works as `[3, 2]`, `[2, 4]`, and `[1, 4]`, while capacity `5` would need `4` days.

If this is new:

- Search over the answer, not over positions.
- A capacity is `feasible` if a greedy left-to-right simulation finishes within `days` days.
- Feasible capacities form a monotonic range, which is why binary search works.
