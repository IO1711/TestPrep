# Mock Test 03

Target time: 4 hours.

This mock test focuses on prefix sums and hash maps. These patterns show up often because they turn slow subarray logic into linear-time solutions.

## Start Here

1. Set a `4-hour` timer.
2. Solve tasks `A-D` in order.
3. Use the matching files under `test_prep_03/Sources/`.
4. If a task involves counting many subarrays, think about `Int64` for the answer.

## Finish Here

1. Write the prefix sum meaning for every task that used it.
2. Note where a dictionary saved time.

## Task A. Balanced Reactions

You are given a string consisting only of `+` and `-`.

Count how many substrings contain the same number of `+` and `-` characters.

Input:

- `text`: a string made only of `+` and `-` (`1 <= text.count <= 200000`).

Output:

- Return the number of balanced substrings.

Example:

```swift
Solution.solve(text: "+-+-")
// 4
```

Why: The balanced substrings are `"+-"` at positions `1...2`, `"-+"` at `2...3`, `"+-"` at `3...4`, and the whole string `"+-+-"`.

If this is new:

- Map `+` to `+1` and `-` to `-1`.
- A substring has equal numbers of `+` and `-` exactly when the prefix sums at its ends are equal.
- So the problem becomes: how many pairs of equal prefix sums exist.

## Task B. Exact Budget

You are given an array of integers and a target `target`. Count how many contiguous subarrays have sum exactly `target`.

Input:

- `values`: integers (`1 <= values.count <= 200000`, each `-10^9 <= values[i] <= 10^9`).
- `target`: required sum (`-10^18 <= target <= 10^18`).

Output:

- Return the number of subarrays with sum exactly `target`.

Example:

```swift
Solution.solve(values: [1, 2, 3, -2, 2], target: 3)
// 4
```

Why: The subarrays `[1, 2]`, `[3]`, `[2, 3, -2]`, and `[3, -2, 2]` all sum to `3`.

If this is new:

- Let `prefix[i]` be the sum of the first `i` elements.
- A subarray sum from `l` to `r` is `prefix[r] - prefix[l - 1]`.
- So for each current prefix `p`, you need to know how many earlier prefixes were `p - target`.
- Store prefix frequencies in a dictionary.

## Task C. Longest Zero Balance

Find the length of the longest contiguous subarray whose sum is `0`.

Input:

- `values`: integers (`1 <= values.count <= 200000`, each `-10^9 <= values[i] <= 10^9`).

Output:

- Return the maximum length.

Example:

```swift
Solution.solve(values: [1, 2, -3, 3, -1, -2, 4, -4])
// 8
```

Why: The entire array sums to `0`, so the longest zero-sum subarray has length `8`.

If this is new:

- If the same prefix sum appears at positions `i` and `j`, then the sum of the subarray between them is `0`.
- So store the first index where each prefix sum appeared.
- When the prefix repeats, update the best length.

## Task D. Divisible Signals

Count how many contiguous subarrays have a sum divisible by `divisor`.

Input:

- `values`: integers (`1 <= values.count <= 200000`, each `-10^9 <= values[i] <= 10^9`).
- `divisor`: positive divisor (`1 <= divisor <= 10^9`).

Output:

- Return the number of contiguous subarrays whose sum is divisible by `divisor`.

Example:

```swift
Solution.solve(values: [4, 5, 0, -2, -3, 1], divisor: 5)
// 7
```

Why: There are `7` valid subarrays, including `[5]`, `[5, 0]`, `[0]`, `[0, -2, -3]`, `[-2, -3]`, `[5, 0, -2, -3]`, and the whole array.

If this is new:

- Two prefix sums give a subarray divisible by `divisor` when they have the same remainder modulo `divisor`.
- Be careful with negative numbers in Swift: normalize remainders with `((x % divisor) + divisor) % divisor`.
