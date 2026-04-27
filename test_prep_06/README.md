# Mock Test 06

Target time: 4 hours.

This mock introduces grid traversal. It is slightly beyond the narrowest first-round expectation, so the teaching notes are more direct here.

## Start Here

1. Set a `4-hour` timer.
2. Solve tasks `A-D` in order.
3. Use the matching solution files under `test_prep_06/Sources/`.
4. When you code BFS, decide early what goes into the queue: usually row, column, and maybe distance.

## Finish Here

1. Write which tasks used DFS and which used BFS.
2. Note how you marked cells as visited.

## Task A. Count Islands

You are given a grid of `0` and `1`. Cells with value `1` form land. Count how many connected components of land exist using 4-directional adjacency.

Input:

- `grid`: strings of equal length made of `0` and `1`, with `1 <= grid.count <= 500` and `1 <= grid[row].count <= 500`.

Output:

- Return the number of islands.

Example:

```swift
Solution.solve(grid: ["11000", "11010", "00101", "00111"])
// 3
```

Why: There is one island in the top-left, one isolated `1` in the second row, and one larger island in the bottom-right, so the total is `3`.

If this is new:

- This is a graph problem hidden inside a grid.
- Each land cell is a node.
- Two land cells are connected if they touch up, down, left, or right.
- To count islands, start a DFS or BFS from every unvisited land cell and mark the whole component.

## Task B. Shortest Path in Grid

You are given a grid where `.` means free cell and `#` means wall. Find the length of the shortest path from the top-left cell to the bottom-right cell using 4-directional moves.

If the destination is unreachable, return `-1`.

Input:

- `grid`: strings of equal length made of `.` and `#`, with `1 <= grid.count <= 500` and `1 <= grid[row].count <= 500`.

Output:

- Return the length of the shortest path, or `-1` if the destination cannot be reached.

Example:

```swift
Solution.solve(grid: ["...#", ".#..", "...."])
// 5
```

Why: One shortest route is right, right, down, down, right, which reaches the bottom-right cell in `5` moves.

If this is new:

- In an unweighted grid, `BFS` gives the shortest path length.
- Push the start cell into a queue.
- Visit neighbors in increasing distance order automatically because BFS is layer by layer.

## Task C. Rotting Oranges

Each cell of a grid is one of:

- `0` = empty,
- `1` = fresh orange,
- `2` = rotten orange.

Every minute, each rotten orange turns its 4-directional fresh neighbors rotten.

Find the minimum number of minutes needed to rot all fresh oranges, or return `-1` if impossible.

Input:

- `grid`: matrix values from `{0, 1, 2}` with `1 <= grid.count <= 500` and `1 <= grid[row].count <= 500`.

Output:

- Return the minimum number of minutes needed to rot all fresh oranges, or `-1` if some fresh orange can never rot.

Example:

```swift
Solution.solve(grid: [[2, 1, 1], [1, 1, 0], [0, 1, 1]])
// 4
```

Why: The infection spreads outward from the top-left rotten orange, and the bottom-right fresh orange becomes rotten after `4` minutes.

If this is new:

- This is `multi-source BFS`.
- Put all initially rotten oranges into the queue at time `0`.
- Then let BFS spread the infection outward.

## Task D. Distance to Nearest Zero

You are given a grid of `0` and `1`. For each cell, return the distance to the nearest cell containing `0`, using 4-directional moves.

Input:

- `grid`: matrix values from `{0, 1}` with `1 <= grid.count <= 500` and `1 <= grid[row].count <= 500`.

Output:

- Return a matrix of the same size where each cell stores its distance to the nearest `0`.

Example:

```swift
Solution.solve(grid: [[0, 0, 0], [0, 1, 0], [1, 1, 1]])
// [[0, 0, 0], [0, 1, 0], [1, 2, 1]]
```

Why: The center cell is one step away from a `0`, and the bottom-middle cell is two steps away from the nearest `0`.

If this is new:

- Another multi-source BFS.
- All `0` cells start in the queue with distance `0`.
- Distances then spread outward to all `1` cells.
