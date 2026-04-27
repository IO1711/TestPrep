import Foundation

extension TaskReferenceSolvers {
    static func solveCountIslandsOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let rows = scanner.readInt()
        let columns = scanner.readInt()
        var grid: [[Character]] = []
        for _ in 0..<rows {
            grid.append(Array(scanner.readString()))
        }

        var visited = Array(repeating: Array(repeating: false, count: columns), count: rows)
        let directions = [(1, 0), (-1, 0), (0, 1), (0, -1)]
        var islands = 0

        for row in 0..<rows {
            for column in 0..<columns where grid[row][column] == "1" && !visited[row][column] {
                islands += 1
                var queue = [(row, column)]
                var index = 0
                visited[row][column] = true

                while index < queue.count {
                    let (currentRow, currentColumn) = queue[index]
                    index += 1

                    for (dr, dc) in directions {
                        let nextRow = currentRow + dr
                        let nextColumn = currentColumn + dc
                        guard nextRow >= 0, nextRow < rows, nextColumn >= 0, nextColumn < columns else {
                            continue
                        }
                        guard grid[nextRow][nextColumn] == "1", !visited[nextRow][nextColumn] else {
                            continue
                        }
                        visited[nextRow][nextColumn] = true
                        queue.append((nextRow, nextColumn))
                    }
                }
            }
        }

        return String(islands)
    }

    static func solveShortestGridPathOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let rows = scanner.readInt()
        let columns = scanner.readInt()
        var grid: [[Character]] = []
        for _ in 0..<rows {
            grid.append(Array(scanner.readString()))
        }

        guard grid[0][0] == ".", grid[rows - 1][columns - 1] == "." else {
            return "-1"
        }
        if rows == 1 && columns == 1 {
            return "0"
        }

        let directions = [(1, 0), (-1, 0), (0, 1), (0, -1)]
        var distance = Array(repeating: Array(repeating: -1, count: columns), count: rows)
        var queue = [(0, 0)]
        var index = 0
        distance[0][0] = 0

        while index < queue.count {
            let (row, column) = queue[index]
            index += 1

            for (dr, dc) in directions {
                let nextRow = row + dr
                let nextColumn = column + dc
                guard nextRow >= 0, nextRow < rows, nextColumn >= 0, nextColumn < columns else {
                    continue
                }
                guard grid[nextRow][nextColumn] == ".", distance[nextRow][nextColumn] == -1 else {
                    continue
                }

                distance[nextRow][nextColumn] = distance[row][column] + 1
                queue.append((nextRow, nextColumn))
            }
        }

        return String(distance[rows - 1][columns - 1])
    }

    static func solveRottingOrangesOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let rows = scanner.readInt()
        let columns = scanner.readInt()
        var grid = Array(repeating: Array(repeating: 0, count: columns), count: rows)
        var queue: [(row: Int, column: Int, minute: Int)] = []
        var fresh = 0

        for row in 0..<rows {
            for column in 0..<columns {
                let value = scanner.readInt()
                grid[row][column] = value
                if value == 2 {
                    queue.append((row, column, 0))
                } else if value == 1 {
                    fresh += 1
                }
            }
        }

        if fresh == 0 {
            return "0"
        }

        let directions = [(1, 0), (-1, 0), (0, 1), (0, -1)]
        var index = 0
        var answer = 0

        while index < queue.count {
            let current = queue[index]
            index += 1
            answer = max(answer, current.minute)

            for (dr, dc) in directions {
                let nextRow = current.row + dr
                let nextColumn = current.column + dc
                guard nextRow >= 0, nextRow < rows, nextColumn >= 0, nextColumn < columns else {
                    continue
                }
                guard grid[nextRow][nextColumn] == 1 else {
                    continue
                }
                grid[nextRow][nextColumn] = 2
                fresh -= 1
                queue.append((nextRow, nextColumn, current.minute + 1))
            }
        }

        return fresh == 0 ? String(answer) : "-1"
    }

    static func solveDistanceToNearestZeroOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let rows = scanner.readInt()
        let columns = scanner.readInt()
        var grid = Array(repeating: Array(repeating: 0, count: columns), count: rows)
        var zeroes: [(Int, Int)] = []

        for row in 0..<rows {
            for column in 0..<columns {
                let value = scanner.readInt()
                grid[row][column] = value
                if value == 0 {
                    zeroes.append((row, column))
                }
            }
        }

        let answer = (0..<rows).map { row in
            (0..<columns).map { column in
                if grid[row][column] == 0 {
                    return 0
                }
                return zeroes.map { abs($0.0 - row) + abs($0.1 - column) }.min()!
            }
        }

        return joinedLines(answer.map(\.joinedBySpaces))
    }

    static func solveMinCostClimbOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        var costs: [Int64] = []
        for _ in 0..<count {
            costs.append(scanner.readInt64())
        }

        var dp = Array(repeating: Int64(0), count: count)
        dp[0] = costs[0]
        dp[1] = costs[1]
        if count > 2 {
            for index in 2..<count {
                dp[index] = costs[index] + min(dp[index - 1], dp[index - 2])
            }
        }

        return String(min(dp[count - 1], dp[count - 2]))
    }

    static func solveHouseRobberOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        var values: [Int64] = []
        for _ in 0..<count {
            values.append(scanner.readInt64())
        }

        if count == 1 {
            return String(values[0])
        }

        var previousTwo: Int64 = 0
        var previousOne: Int64 = 0
        for value in values {
            let current = max(previousOne, previousTwo + value)
            previousTwo = previousOne
            previousOne = current
        }

        return String(previousOne)
    }

    static func solveMinimumPathSumOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let rows = scanner.readInt()
        let columns = scanner.readInt()
        var grid = Array(repeating: Array(repeating: Int64(0), count: columns), count: rows)
        for row in 0..<rows {
            for column in 0..<columns {
                grid[row][column] = scanner.readInt64()
            }
        }

        var dp = Array(repeating: Array(repeating: Int64(0), count: columns), count: rows)
        for row in 0..<rows {
            for column in 0..<columns {
                if row == 0 && column == 0 {
                    dp[row][column] = grid[row][column]
                } else if row == 0 {
                    dp[row][column] = dp[row][column - 1] + grid[row][column]
                } else if column == 0 {
                    dp[row][column] = dp[row - 1][column] + grid[row][column]
                } else {
                    dp[row][column] = min(dp[row - 1][column], dp[row][column - 1]) + grid[row][column]
                }
            }
        }

        return String(dp[rows - 1][columns - 1])
    }

    static func solveLongestCommonSubsequenceOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let first = Array(scanner.readString())
        let second = Array(scanner.readString())
        var dp = Array(repeating: Array(repeating: 0, count: second.count + 1), count: first.count + 1)

        for i in 1...first.count {
            for j in 1...second.count {
                if first[i - 1] == second[j - 1] {
                    dp[i][j] = dp[i - 1][j - 1] + 1
                } else {
                    dp[i][j] = max(dp[i - 1][j], dp[i][j - 1])
                }
            }
        }

        return String(dp[first.count][second.count])
    }

    static func solveValidBracketsOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let characters = Array(scanner.readString())
        var stack: [Character] = []
        let pairs: [Character: Character] = [")": "(", "]": "[", "}": "{"]

        for character in characters {
            if character == "(" || character == "[" || character == "{" {
                stack.append(character)
            } else {
                guard let expected = pairs[character], stack.last == expected else {
                    return "NO"
                }
                stack.removeLast()
            }
        }

        return stack.isEmpty ? "YES" : "NO"
    }

    static func solveSimplifyUnixPathOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let path = scanner.readString()
        var stack: [String] = []

        for component in path.split(separator: "/") {
            if component == "." || component.isEmpty {
                continue
            }
            if component == ".." {
                if !stack.isEmpty {
                    stack.removeLast()
                }
            } else {
                stack.append(String(component))
            }
        }

        return "/" + stack.joined(separator: "/")
    }

    static func solveReversePolishNotationOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        var stack: [Int] = []

        for _ in 0..<count {
            let token = scanner.readString()
            switch token {
            case "+":
                let right = stack.removeLast()
                let left = stack.removeLast()
                stack.append(left + right)
            case "-":
                let right = stack.removeLast()
                let left = stack.removeLast()
                stack.append(left - right)
            case "*":
                let right = stack.removeLast()
                let left = stack.removeLast()
                stack.append(left * right)
            case "/":
                let right = stack.removeLast()
                let left = stack.removeLast()
                stack.append(left / right)
            default:
                stack.append(Int(token)!)
            }
        }

        return String(stack.last ?? 0)
    }

    static func solveDecodeStringOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let characters = Array(scanner.readString())
        var countStack: [Int] = []
        var stringStack: [String] = []
        var current = ""
        var number = 0

        for character in characters {
            if character.isNumber {
                number = number * 10 + Int(String(character))!
            } else if character == "[" {
                countStack.append(number)
                stringStack.append(current)
                number = 0
                current = ""
            } else if character == "]" {
                let repeatCount = countStack.removeLast()
                let prefix = stringStack.removeLast()
                current = prefix + String(repeating: current, count: repeatCount)
            } else {
                current.append(character)
            }
        }

        return current
    }

    static func solveSplitArrayLargestSumOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        let parts = scanner.readInt()
        var values: [Int64] = []
        for _ in 0..<count {
            values.append(scanner.readInt64())
        }

        var low = values.max()!
        var high = values.reduce(0, +)
        var answer = high

        func canSplit(with limit: Int64) -> Bool {
            var usedParts = 1
            var current: Int64 = 0
            for value in values {
                if current + value > limit {
                    usedParts += 1
                    current = value
                } else {
                    current += value
                }
            }
            return usedParts <= parts
        }

        while low <= high {
            let mid = (low + high) / 2
            if canSplit(with: mid) {
                answer = mid
                high = mid - 1
            } else {
                low = mid + 1
            }
        }

        return String(answer)
    }

    static func solveShipPackagesOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        let days = scanner.readInt()
        var weights: [Int64] = []
        for _ in 0..<count {
            weights.append(scanner.readInt64())
        }

        var low = weights.max()!
        var high = weights.reduce(0, +)
        var answer = high

        func canShip(with capacity: Int64) -> Bool {
            var usedDays = 1
            var current: Int64 = 0
            for weight in weights {
                if current + weight > capacity {
                    usedDays += 1
                    current = weight
                } else {
                    current += weight
                }
            }
            return usedDays <= days
        }

        while low <= high {
            let mid = (low + high) / 2
            if canShip(with: mid) {
                answer = mid
                high = mid - 1
            } else {
                low = mid + 1
            }
        }

        return String(answer)
    }

    static func solveMinimumEatingSpeedOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        let hours = scanner.readInt64()
        var piles: [Int64] = []
        for _ in 0..<count {
            piles.append(scanner.readInt64())
        }

        var low: Int64 = 1
        var high = piles.max()!
        var answer = high

        func requiredHours(for speed: Int64) -> Int64 {
            piles.reduce(0) { partial, pile in
                partial + (pile + speed - 1) / speed
            }
        }

        while low <= high {
            let mid = (low + high) / 2
            if requiredHours(for: mid) <= hours {
                answer = mid
                high = mid - 1
            } else {
                low = mid + 1
            }
        }

        return String(answer)
    }

    static func solveRescueBoatsOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        let limit = scanner.readInt()
        var weights: [Int] = []
        for _ in 0..<count {
            weights.append(scanner.readInt())
        }
        weights.sort()

        var left = 0
        var right = weights.count - 1
        var boats = 0

        while left <= right {
            if left == right {
                boats += 1
                break
            }
            if weights[left] + weights[right] <= limit {
                left += 1
            }
            right -= 1
            boats += 1
        }

        return String(boats)
    }
}
