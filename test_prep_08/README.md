# Mock Test 08

Target time: 4 hours.

This mock is about parsing and stacks. It is good practice for turning a text problem into a clear state machine.

## Start Here

1. Set a `4-hour` timer.
2. Solve tasks `A-D` in order.
3. Use the matching solution files under `test_prep_08/Sources/`.
4. For string tasks, converting to `[Character]` or `[UInt8]` often makes indexing easier.

## Finish Here

1. Note where a stack simplified nested structure.
2. Write which tasks were mostly parsing versus mostly algorithmic.

## Task A. Valid Brackets

Given a string containing only `()[]{}`, determine whether it is valid.

A string is valid if every opening bracket is closed by the correct type and in the correct order.

Input:

- `text`: string containing only bracket characters (`1 <= text.count <= 200000`).

Output:

- Return `true` if the string is valid, otherwise return `false`.

Example:

```swift
Solution.solve(text: "([]){}")
// true
```

Why: Every opening bracket is closed by the matching type, and the nesting order is correct.

If this is new:

- A `stack` is the standard tool for matching nested structures.
- Push opening brackets.
- When you see a closing bracket, it must match the bracket on top of the stack.

## Task B. Simplify Unix Path

Given an absolute Unix path, simplify it.

Rules:

- `.` means current directory,
- `..` means go to the parent directory,
- multiple slashes should be treated as one.

Input:

- `path`: absolute Unix path string.

Output:

- Return the simplified absolute path.

Example:

```swift
Solution.solve(path: "/a/./b/../../c/")
// "/c"
```

Why: `.` changes nothing, `b/..` cancels out, then `a/..` also cancels out, leaving only `/c`.

If this is new:

- Split the path by `/`.
- Use a stack of path components.
- Ignore empty parts and `.`.
- Pop for `..` if possible.

## Task C. Reverse Polish Notation

Evaluate an arithmetic expression written in Reverse Polish Notation.

Allowed operators are `+`, `-`, `*`, `/`. Division truncates toward zero.

Input:

- `tokens`: RPN tokens (`1 <= tokens.count <= 200000`).

Output:

- Return the integer value of the expression.

Example:

```swift
Solution.solve(tokens: ["2", "1", "+", "3", "*"])
// 9
```

Why: First `2 + 1 = 3`, then `3 * 3 = 9`.

If this is new:

- In Reverse Polish Notation, operators appear after their operands.
- Push numbers onto a stack.
- When you see an operator, pop the top two numbers, apply the operator, and push the result back.

## Task D. Decode String

Decode an encoded string where patterns look like `k[encoded]`, meaning the bracket content is repeated `k` times.

Input is guaranteed to be valid and nesting is allowed.

Input:

- `text`: encoded string (`1 <= text.count <= 200000`).

Output:

- Return the decoded string.

Example:

```swift
Solution.solve(text: "3[a2[c]]")
// "accaccacc"
```

Why: `2[c]` becomes `"cc"`, then `a2[c]` becomes `"acc"`, and repeating that three times gives `"accaccacc"`.

If this is new:

- Use a stack to remember the previous string and repeat count when you enter a bracket.
- Build the current chunk until `]` appears.
- Then pop, repeat the chunk, and attach it back.
