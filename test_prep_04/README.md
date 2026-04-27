# Mock Test 04

Target time: 4 hours.

This mock builds comfort with monotonic data structures. These patterns feel unfamiliar at first, but they are extremely common in contests.

## Start Here

1. Set a `4-hour` timer.
2. Solve tasks `A-D` in order.
3. Use the matching solution files under `test_prep_04/Sources/`.
4. Draw a tiny example by hand before coding if the deque or stack logic feels slippery.

## Finish Here

1. Explain the invariant of each deque or stack you used.
2. Note which tasks used indices instead of values.

## Task A. Stable Segment

You are given an array and an integer `limit`. Find the length of the longest contiguous segment such that:

`max(segment) - min(segment) <= limit`

Input:

- `values`: integers (`1 <= values.count <= 200000`, each `-10^9 <= values[i] <= 10^9`).
- `limit`: allowed difference between the maximum and minimum values in the segment (`0 <= limit <= 10^9`).

Output:

- Return the maximum valid length.

Example:

```swift
Solution.solve(values: [4, 5, 5, 6, 7, 3, 4, 5], limit: 2)
// 4
```

Why: The segment `[4, 5, 5, 6]` has maximum `6`, minimum `4`, and difference `2`, so length `4` is valid.

If this is new:

- Keep one increasing deque for candidate minimums and one decreasing deque for candidate maximums.
- That lets you know the current min and max in `O(1)` per step.
- Combine that with a sliding window.

## Task B. Daily Temperatures

For each day, return how many days you have to wait until a warmer temperature appears. If no warmer day exists, return `0` for that day.

Input:

- `temperatures`: daily temperatures (`1 <= temperatures.count <= 200000`, each `-10^9 <= temperatures[i] <= 10^9`).

Output:

- Return an array where each position contains the waiting time for a warmer temperature.

Example:

```swift
Solution.solve(temperatures: [73, 74, 75, 71, 69, 72, 76, 73])
// [1, 1, 4, 2, 1, 1, 0, 0]
```

Why: From `73` you wait `1` day for `74`, from `75` you wait `4` days for `76`, and the last two days never see a warmer temperature, so they get `0`.

If this is new:

- This is a `monotonic stack`.
- Scan from left to right.
- Keep indices of days whose answer is not known yet.
- When you find a warmer day, pop colder days and fill their answers.

## Task C. Largest Rectangle in Histogram

Given bar heights of a histogram, find the maximum rectangle area.

Input:

- `heights`: bar heights (`1 <= heights.count <= 200000`, each `1 <= heights[i] <= 10^9`).

Output:

- Return the maximum rectangle area.

Example:

```swift
Solution.solve(heights: [2, 1, 5, 6, 2, 3])
// 10
```

Why: The best rectangle uses the bars with heights `5` and `6`, where the limiting height is `5` across width `2`, so the area is `5 * 2 = 10`.

If this is new:

- For each bar, you want the nearest smaller bar on the left and on the right.
- A monotonic increasing stack helps find those boundaries.
- Area is `height * width`, where width is the range where that bar is the minimum height.

## Task D. Trapped Rain Water

Given heights of bars, compute how much water is trapped after rain.

Input:

- `heights`: bar heights (`1 <= heights.count <= 200000`, each `0 <= heights[i] <= 10^9`).

Output:

- Return the total amount of trapped water.

Example:

```swift
Solution.solve(heights: [0, 1, 0, 2, 1, 0, 1, 3, 2, 1, 2, 1])
// 6
```

Why: Water is trapped above the low bars in the middle, with amounts `1 + 1 + 2 + 1 + 1 = 6`.

If this is new:

- The cleanest solution here is usually `two pointers`.
- Keep `leftMax` and `rightMax`.
- Move the side with the smaller current height because that side's water level is already determined.
