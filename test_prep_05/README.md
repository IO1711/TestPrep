# Mock Test 05

Target time: 4 hours.

This mock test is about sorting, intervals, and binary search. These patterns are common in backend-style screening tasks and still realistic for contest rounds.

## Start Here

1. Set a `4-hour` timer.
2. Solve `A-D` in order.
3. Use the matching solution files under `test_prep_05/Sources/`.
4. Sort first if the task smells like interval merging or nearest search.

## Finish Here

1. Write which tasks required sorting before the main logic.
2. Note where the answer itself was binary-searched.

## Task A. Merge Busy Ranges

You are given closed intervals. Merge all intersecting intervals and return the result.

Input:

- `intervals`: closed intervals `(left, right)` where `1 <= intervals.count <= 200000` and `-10^9 <= left <= right <= 10^9`.

Output:

- Return the merged intervals in increasing order.

Example:

```swift
Solution.solve(intervals: [(1, 3), (2, 6), (8, 10), (15, 18)])
// [(1, 6), (8, 10), (15, 18)]
```

Why: `(1, 3)` and `(2, 6)` overlap, so they merge into `(1, 6)`, while the other two intervals stay separate.

If this is new:

- Sort intervals by starting point.
- Walk left to right.
- Either extend the current merged interval or start a new one.

## Task B. Meeting Rooms

You are given meeting intervals. Find the minimum number of rooms required so that all meetings can happen without overlap.

Input:

- `meetings`: intervals `(start, end)` where `1 <= meetings.count <= 200000` and `-10^9 <= start < end <= 10^9`.

Output:

- Return the minimum number of rooms needed.

Example:

```swift
Solution.solve(meetings: [(0, 30), (5, 10), (15, 20)])
// 2
```

Why: The meeting `(0, 30)` overlaps with both other meetings, so it needs one room while `(5, 10)` and `(15, 20)` can share a second room.

If this is new:

- One clean idea is a `sweep line`.
- Split each interval into a start event and an end event.
- Sort events by time and track how many meetings are active at once.

## Task C. Closest Timestamp

You are given a sorted array and some queries. For each query, return the array value closest to the query.

If two values are equally close, return the smaller one.

Input:

- `values`: integers in nondecreasing order (`1 <= values.count <= 200000`).
- `queries`: query values (`1 <= queries.count <= 200000`).

Output:

- Return an array where each answer is the closest value in `values` for the matching query in `queries`.

Example:

```swift
Solution.solve(values: [1, 4, 6, 8, 10], queries: [0, 5, 7, 11])
// [1, 4, 6, 10]
```

Why: `0` is closest to `1`, `5` is equally close to `4` and `6` so you choose `4`, `7` is equally close to `6` and `8` so you choose `6`, and `11` is closest to `10`.

If this is new:

- This is classic `binary search`.
- Find the insertion position for the query.
- Compare the nearest value on the left and the nearest value on the right.

## Task D. Maximum Minimum Gap

You are given positions on a line and need to install exactly `offices` offices so that the minimum distance between any two chosen offices is as large as possible.

Input:

- `positions`: positions on the line (`2 <= positions.count <= 200000`, each `-10^9 <= positions[i] <= 10^9`).
- `offices`: number of offices to place (`2 <= offices <= positions.count`).

Output:

- Return the maximum possible minimum distance.

Example:

```swift
Solution.solve(positions: [1, 2, 8, 12, 17], offices: 3)
// 7
```

Why: Choosing positions `1`, `8`, and `17` gives gaps `7` and `9`, so the minimum gap is `7`, and no arrangement can make the minimum gap larger.

If this is new:

- This is `binary search on the answer`.
- Guess a distance `d`.
- Greedily check whether you can place at least `offices` offices with gaps of at least `d`.
- If yes, try bigger. If not, try smaller.
