# Mock Test 09

Target time: 4 hours.

This mock leans into binary search on the answer and greedy feasibility checks. These are very useful contest techniques once you spot them.

## Start Here

1. Set a `4-hour` timer.
2. Solve tasks `A-D` in order.
3. Use the matching solution files under `test_prep_09/Sources/`.
4. When you think a task wants binary search, first ask: what condition can I check greedily?

## Finish Here

1. Write the predicate you binary-searched in every relevant task.
2. Note which task was pure greedy and which combined greedy with binary search.

## Task A. Split Array Largest Sum

Split an array into exactly `parts` nonempty contiguous parts so that the largest part sum is as small as possible.

Input:

- `values`: positive integers (`1 <= values.count <= 200000`, each `1 <= values[i] <= 10^9`).
- `parts`: required number of contiguous parts (`1 <= parts <= values.count`).

Output:

- Return the minimum possible largest part sum.

Example:

```swift
Solution.solve(values: [7, 2, 5, 10, 8], parts: 2)
// 18
```

Why: Splitting as `[7, 2, 5]` and `[10, 8]` gives largest part sum `18`, and no split into two parts can make that maximum smaller.

If this is new:

- You usually cannot build the answer directly.
- Instead, guess a maximum allowed segment sum `mid`.
- Greedily count how many segments are needed if no segment may exceed `mid`.
- If you need too many segments, `mid` is too small.

## Task B. Ship Packages Within D Days

You are given package weights in order. Find the minimum ship capacity needed to send all packages within `days` days.

Input:

- `weights`: positive package weights in fixed order (`1 <= weights.count <= 200000`, each `1 <= weights[i] <= 10^9`).
- `days`: number of days available (`1 <= days <= weights.count`).

Output:

- Return the minimum ship capacity.

Example:

```swift
Solution.solve(weights: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], days: 5)
// 15
```

Why: Capacity `15` works with groups `[1, 2, 3, 4, 5]`, `[6, 7]`, `[8]`, `[9]`, and `[10]`, while capacity `14` would need more than `5` days.

If this is new:

- This is the same `binary search on answer` shape as Task A.
- Guess a capacity.
- Simulate how many days that capacity would require.

## Task C. Minimum Eating Speed

You are given pile sizes and `hours` hours. In one hour, you may eat from exactly one pile, removing up to `k` items from it.

Find the minimum integer `k` that lets all piles be finished within `hours`.

Input:

- `piles`: positive pile sizes (`1 <= piles.count <= 200000`, each `1 <= piles[i] <= 10^9`).
- `hours`: total available hours (`piles.count <= hours <= 10^18`).

Output:

- Return the minimum valid eating speed.

Example:

```swift
Solution.solve(piles: [3, 6, 7, 11], hours: 8)
// 4
```

Why: At speed `4`, the required time is `1 + 2 + 2 + 3 = 8` hours, while speed `3` would take `10` hours.

If this is new:

- Bigger eating speed always helps, never hurts.
- That monotonic behavior is the sign that binary search might work.
- For a candidate speed `k`, compute total hours as the sum of ceiling divisions.

## Task D. Rescue Boats

Each boat can carry at most two people and has weight limit `limit`. Find the minimum number of boats needed.

Input:

- `weights`: people weights (`1 <= weights.count <= 200000`, each `1 <= weights[i] <= limit`).
- `limit`: boat weight limit (`1 <= limit <= 10^9`).

Output:

- Return the minimum number of boats needed.

Example:

```swift
Solution.solve(weights: [3, 2, 2, 1], limit: 3)
// 3
```

Why: After sorting to `[1, 2, 2, 3]`, you can use boats for `(1, 2)`, `(2)`, and `(3)`, so the minimum is `3`.

If this is new:

- Sort the weights.
- Try to pair the lightest remaining person with the heaviest remaining person.
- If they fit together, use one boat and move both pointers.
- Otherwise, the heaviest person must go alone.
