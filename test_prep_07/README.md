# Mock Test 07

Target time: 4 hours.

This mock introduces dynamic programming. That is probably beyond your current Swift notes, so every task includes a stronger explanation.

## Start Here

1. Set a `4-hour` timer.
2. Solve tasks `A-D` in order.
3. Use the matching solution files under `test_prep_07/Sources/`.
4. Before coding, define clearly what your `dp` state means.

## Finish Here

1. Write the recurrence for every DP task.
2. Note whether you could reduce memory usage.

## Task A. Min Cost Climb

You are given an array `costs`, where `costs[i]` is the price of stepping on stair `i`.

You may start from stair `0` or stair `1`, and each move may climb either `1` or `2` stairs.

Find the minimum total cost to reach just beyond the last stair.

Input:

- `costs`: stair costs (`2 <= costs.count <= 200000`, each `0 <= costs[i] <= 10^9`).

Output:

- Return the minimum total cost.

Example:

```swift
Solution.solve(costs: [10, 15, 20])
// 15
```

Why: Starting on stair `1`, paying `15`, and then jumping past the end is cheaper than any route that steps on the stair with cost `20`.

If this is new:

- `Dynamic programming` means solving a big problem by storing answers for smaller subproblems.
- Here a natural state is: minimum cost to arrive at stair `i`.
- From each state, you transition from `i - 1` or `i - 2`.

## Task B. House Robber

You are given values in houses along a street. You cannot take two adjacent houses.

Find the maximum amount you can take.

Input:

- `values`: house values (`1 <= values.count <= 200000`, each `0 <= values[i] <= 10^9`).

Output:

- Return the maximum amount that can be taken.

Example:

```swift
Solution.solve(values: [2, 7, 9, 3, 1])
// 12
```

Why: Taking houses with values `2`, `9`, and `1` gives `12`, and those houses are not adjacent.

If this is new:

- At each house, you choose between skipping it and keeping the previous best, or taking it and adding its value to the best up to `i - 2`.
- That choice gives a simple DP recurrence.

## Task C. Minimum Path Sum

You are given a grid of nonnegative integers. Starting at the top-left cell, move only right or down to reach the bottom-right cell.

Find the minimum possible path sum.

Input:

- `grid`: matrix of nonnegative integers with `1 <= grid.count <= 1000`, `1 <= grid[row].count <= 1000`, and `0 <= grid[row][column] <= 10^9`.

Output:

- Return the minimum path sum.

Example:

```swift
Solution.solve(grid: [[1, 3, 1], [1, 5, 1], [4, 2, 1]])
// 7
```

Why: The path `1 -> 3 -> 1 -> 1 -> 1` has total sum `7`, which is smaller than any other right-and-down route.

If this is new:

- Define `dp[i][j]` as the minimum cost to reach cell `(i, j)`.
- You can only come from the top or from the left.
- So each state depends on already solved smaller states.

## Task D. Longest Common Subsequence

Given two strings `first` and `second`, find the length of their longest common subsequence.

A subsequence does not need to be contiguous.

Input:

- `first`: string (`1 <= first.count <= 2000`).
- `second`: string (`1 <= second.count <= 2000`).

Output:

- Return the length of the longest common subsequence.

Example:

```swift
Solution.solve(first: "abcde", second: "ace")
// 3
```

Why: `"ace"` is a subsequence of both strings, so the longest common subsequence has length `3`.

If this is new:

- Let `dp[i][j]` be the answer for prefixes `first[0..<i]` and `second[0..<j]`.
- If the last characters match, extend the subsequence.
- Otherwise, drop one character from one side or the other and take the best.
