import Foundation

extension TaskReferenceSolvers {
    static func solveLongestDistinctOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        var values: [Int] = []
        values.reserveCapacity(count)
        for _ in 0..<count {
            values.append(scanner.readInt())
        }

        var best = 0
        for start in 0..<count {
            var seen: Set<Int> = []
            for end in start..<count {
                if seen.contains(values[end]) {
                    break
                }
                seen.insert(values[end])
                best = max(best, end - start + 1)
            }
        }

        return String(best)
    }

    static func solveShortestSubarrayAtLeastTargetOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        let target = scanner.readInt64()
        var values: [Int64] = []
        values.reserveCapacity(count)
        for _ in 0..<count {
            values.append(scanner.readInt64())
        }

        var best = Int.max
        for start in 0..<count {
            var sum: Int64 = 0
            for end in start..<count {
                sum += values[end]
                if sum >= target {
                    best = min(best, end - start + 1)
                    break
                }
            }
        }

        return best == Int.max ? "-1" : String(best)
    }

    static func solveSortedIntersectionOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let n = scanner.readInt()
        let m = scanner.readInt()
        var first: [Int] = []
        var second: [Int] = []
        for _ in 0..<n {
            first.append(scanner.readInt())
        }
        for _ in 0..<m {
            second.append(scanner.readInt())
        }

        var answer: [Int] = []
        var i = 0
        var j = 0
        while i < first.count && j < second.count {
            if first[i] == second[j] {
                answer.append(first[i])
                i += 1
                j += 1
            } else if first[i] < second[j] {
                i += 1
            } else {
                j += 1
            }
        }

        return answer.isEmpty ? "EMPTY" : answer.joinedBySpaces
    }

    static func solveSlidingWindowMaximumOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let n = scanner.readInt()
        let windowSize = scanner.readInt()
        var values: [Int] = []
        for _ in 0..<n {
            values.append(scanner.readInt())
        }

        var answer: [Int] = []
        for start in 0...(n - windowSize) {
            answer.append(values[start..<(start + windowSize)].max()!)
        }

        return answer.joinedBySpaces
    }

    static func solveCharacterReplacementOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let text = Array(scanner.readString())
        let maxChanges = scanner.readInt()

        var best = 0
        for start in 0..<text.count {
            var counts = Array(repeating: 0, count: 26)
            var maxFrequency = 0
            for end in start..<text.count {
                let index = Int(text[end].asciiValue! - 65)
                counts[index] += 1
                maxFrequency = max(maxFrequency, counts[index])
                let windowLength = end - start + 1
                if windowLength - maxFrequency <= maxChanges {
                    best = max(best, windowLength)
                }
            }
        }

        return String(best)
    }

    static func solveMinimumCoverOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let source = Array(scanner.readString())
        let target = Array(scanner.readString())

        var needed = Array(repeating: 0, count: 26)
        for character in target {
            needed[Int(character.asciiValue! - 97)] += 1
        }

        var bestLength = Int.max
        var bestLeft = -1
        var bestRight = -1

        for left in 0..<source.count {
            var current = Array(repeating: 0, count: 26)
            for right in left..<source.count {
                current[Int(source[right].asciiValue! - 97)] += 1

                var covers = true
                for index in 0..<26 where current[index] < needed[index] {
                    covers = false
                    break
                }

                if covers {
                    let length = right - left + 1
                    if length < bestLength || (length == bestLength && left < bestLeft) {
                        bestLength = length
                        bestLeft = left
                        bestRight = right
                    }
                    break
                }
            }
        }

        return bestLeft == -1 ? "-1" : "\(bestLeft + 1) \(bestRight + 1)"
    }

    static func solveAnagramWindowsOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let source = Array(scanner.readString())
        let target = Array(scanner.readString())

        guard target.count <= source.count else {
            return "0"
        }

        func frequency(of characters: ArraySlice<Character>) -> [Int] {
            var counts = Array(repeating: 0, count: 26)
            for character in characters {
                counts[Int(character.asciiValue! - 97)] += 1
            }
            return counts
        }

        let targetCounts = frequency(of: target[...])
        var answer = 0

        for start in 0...(source.count - target.count) {
            let end = start + target.count - 1
            if frequency(of: source[start...end]) == targetCounts {
                answer += 1
            }
        }

        return String(answer)
    }

    static func solveAtMostTwoDistinctOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        var values: [Int] = []
        for _ in 0..<count {
            values.append(scanner.readInt())
        }

        var best = 0
        for start in 0..<count {
            var counts: [Int: Int] = [:]
            for end in start..<count {
                counts[values[end], default: 0] += 1
                if counts.count > 2 {
                    break
                }
                best = max(best, end - start + 1)
            }
        }

        return String(best)
    }

    static func solveBalancedReactionsOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let text = Array(scanner.readString())
        var answer: Int64 = 0

        for start in 0..<text.count {
            var balance = 0
            for end in start..<text.count {
                balance += text[end] == "+" ? 1 : -1
                if balance == 0 {
                    answer += 1
                }
            }
        }

        return String(answer)
    }

    static func solveExactBudgetCountOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        let target = scanner.readInt64()
        var values: [Int64] = []
        for _ in 0..<count {
            values.append(scanner.readInt64())
        }

        var answer: Int64 = 0
        for start in 0..<count {
            var sum: Int64 = 0
            for end in start..<count {
                sum += values[end]
                if sum == target {
                    answer += 1
                }
            }
        }

        return String(answer)
    }

    static func solveLongestZeroBalanceOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        var values: [Int64] = []
        for _ in 0..<count {
            values.append(scanner.readInt64())
        }

        var best = 0
        for start in 0..<count {
            var sum: Int64 = 0
            for end in start..<count {
                sum += values[end]
                if sum == 0 {
                    best = max(best, end - start + 1)
                }
            }
        }

        return String(best)
    }

    static func solveDivisibleSignalsOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        let divisor = scanner.readInt64()
        var values: [Int64] = []
        for _ in 0..<count {
            values.append(scanner.readInt64())
        }

        var answer: Int64 = 0
        for start in 0..<count {
            var sum: Int64 = 0
            for end in start..<count {
                sum += values[end]
                if normalizedRemainder(sum, modulo: divisor) == 0 {
                    answer += 1
                }
            }
        }

        return String(answer)
    }

    static func solveStableSegmentOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        let limit = scanner.readInt()
        var values: [Int] = []
        for _ in 0..<count {
            values.append(scanner.readInt())
        }

        var best = 0
        for start in 0..<count {
            var currentMin = Int.max
            var currentMax = Int.min
            for end in start..<count {
                currentMin = min(currentMin, values[end])
                currentMax = max(currentMax, values[end])
                if currentMax - currentMin <= limit {
                    best = max(best, end - start + 1)
                }
            }
        }

        return String(best)
    }

    static func solveDailyTemperaturesOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        var temperatures: [Int] = []
        for _ in 0..<count {
            temperatures.append(scanner.readInt())
        }

        var answer = Array(repeating: 0, count: count)
        for day in 0..<count {
            for nextDay in (day + 1)..<count where temperatures[nextDay] > temperatures[day] {
                answer[day] = nextDay - day
                break
            }
        }

        return answer.joinedBySpaces
    }

    static func solveLargestRectangleOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        var heights: [Int64] = []
        for _ in 0..<count {
            heights.append(scanner.readInt64())
        }

        var best: Int64 = 0
        for start in 0..<count {
            var minHeight = Int64.max
            for end in start..<count {
                minHeight = min(minHeight, heights[end])
                let width = Int64(end - start + 1)
                best = max(best, minHeight * width)
            }
        }

        return String(best)
    }

    static func solveTrappedRainWaterOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        var heights: [Int] = []
        for _ in 0..<count {
            heights.append(scanner.readInt())
        }

        guard count > 2 else {
            return "0"
        }

        var trapped = 0
        for index in 0..<count {
            let leftMax = heights[0...index].max()!
            let rightMax = heights[index..<count].max()!
            trapped += max(0, min(leftMax, rightMax) - heights[index])
        }

        return String(trapped)
    }

    static func solveMergeIntervalsOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        var intervals: [(Int, Int)] = []
        for _ in 0..<count {
            intervals.append((scanner.readInt(), scanner.readInt()))
        }

        intervals.sort { lhs, rhs in
            if lhs.0 == rhs.0 {
                return lhs.1 < rhs.1
            }
            return lhs.0 < rhs.0
        }

        var merged: [(Int, Int)] = []
        for interval in intervals {
            if let last = merged.last, interval.0 <= last.1 {
                merged[merged.count - 1] = (last.0, max(last.1, interval.1))
            } else {
                merged.append(interval)
            }
        }

        var lines = [String(merged.count)]
        lines.append(contentsOf: merged.map { "\($0.0) \($0.1)" })
        return joinedLines(lines)
    }

    static func solveMeetingRoomsOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        var events: [(time: Int, delta: Int)] = []
        for _ in 0..<count {
            let start = scanner.readInt()
            let end = scanner.readInt()
            events.append((start, 1))
            events.append((end, -1))
        }

        events.sort { lhs, rhs in
            if lhs.time == rhs.time {
                return lhs.delta < rhs.delta
            }
            return lhs.time < rhs.time
        }

        var current = 0
        var best = 0
        for event in events {
            current += event.delta
            best = max(best, current)
        }

        return String(best)
    }

    static func solveClosestTimestampOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        var values: [Int] = []
        for _ in 0..<count {
            values.append(scanner.readInt())
        }
        let queryCount = scanner.readInt()
        var answers: [String] = []
        for _ in 0..<queryCount {
            let query = scanner.readInt()
            var bestValue = values[0]
            var bestDistance = abs(values[0] - query)
            for value in values.dropFirst() {
                let distance = abs(value - query)
                if distance < bestDistance || (distance == bestDistance && value < bestValue) {
                    bestDistance = distance
                    bestValue = value
                }
            }
            answers.append(String(bestValue))
        }

        return joinedLines(answers)
    }

    static func solveMaximumMinimumGapOutput(_ input: String) -> String {
        var scanner = TokenScanner(input)
        let count = scanner.readInt()
        let offices = scanner.readInt()
        var positions: [Int] = []
        for _ in 0..<count {
            positions.append(scanner.readInt())
        }
        positions.sort()

        func canPlace(with gap: Int) -> Bool {
            var placed = 1
            var last = positions[0]
            for position in positions.dropFirst() where position - last >= gap {
                placed += 1
                last = position
            }
            return placed >= offices
        }

        var low = 0
        var high = positions.last! - positions.first!
        var answer = 0

        while low <= high {
            let mid = (low + high) / 2
            if canPlace(with: mid) {
                answer = mid
                low = mid + 1
            } else {
                high = mid - 1
            }
        }

        return String(answer)
    }
}
