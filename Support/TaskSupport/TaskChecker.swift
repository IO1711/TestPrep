import Foundation

public struct TaskCase {
    public let name: String
    public let rawInput: String
    public let displayInput: String
    public let runActual: () -> String

    public init(name: String, rawInput: String, displayInput: String, runActual: @escaping () -> String) {
        self.name = name
        self.rawInput = rawInput
        self.displayInput = displayInput
        self.runActual = runActual
    }
}

public struct TaskExecutionResult {
    public let target: String
    public let testCase: TaskCase
    public let expected: String
    public let actual: String
    public let passed: Bool
    public let reason: String

    public init(target: String, testCase: TaskCase, expected: String, actual: String, passed: Bool, reason: String) {
        self.target = target
        self.testCase = testCase
        self.expected = expected
        self.actual = actual
        self.passed = passed
        self.reason = reason
    }

    public func failureDescription() -> String {
        [
            "Case: \(testCase.name)",
            "Parameters:",
            testCase.displayInput,
            "Expected:",
            expected.isEmpty ? "<empty>" : expected,
            "Returned:",
            actual.isEmpty ? "<empty>" : actual,
            "Reason:",
            reason
        ].joined(separator: "\n")
    }
}

public enum TaskChecker {
    public static func resolveTarget(_ rawValue: String) throws -> String {
        if rawValue.hasPrefix("test_prep_") {
            return rawValue
        }

        let parts = rawValue.split(separator: "-")
        guard parts.count == 2 else {
            throw TaskCheckerError.invalidTaskIdentifier(rawValue)
        }

        let number = String(parts[0])
        let letter = String(parts[1]).lowercased()
        guard number.count == 2, ["a", "b", "c", "d"].contains(letter) else {
            throw TaskCheckerError.invalidTaskIdentifier(rawValue)
        }

        return "test_prep_\(number)_\(letter)"
    }

    public static func evaluate(target rawTarget: String) throws -> [TaskExecutionResult] {
        let target = try resolveTarget(rawTarget)
        return try TaskCaseCatalog.cases(for: target).map { evaluate(target: target, taskCase: $0) }
    }

    public static func evaluateCase(target rawTarget: String, index: Int) throws -> TaskExecutionResult {
        let target = try resolveTarget(rawTarget)
        let taskCases = try TaskCaseCatalog.cases(for: target)
        guard taskCases.indices.contains(index) else {
            throw TaskCheckerError.invalidCaseIndex(target: target, index: index)
        }
        return evaluate(target: target, taskCase: taskCases[index])
    }

    private static func evaluate(target: String, taskCase: TaskCase) -> TaskExecutionResult {
        let displayInput = TaskArgumentDescriptions.description(
            for: target,
            rawInput: taskCase.rawInput,
            fallback: taskCase.displayInput
        )
        let displayedCase = TaskCase(
            name: taskCase.name,
            rawInput: taskCase.rawInput,
            displayInput: displayInput,
            runActual: taskCase.runActual
        )
        let expected = normalize(TaskReferenceSolvers.expectedOutput(for: target, input: taskCase.rawInput))
        let actual = normalize(taskCase.runActual())

        return TaskExecutionResult(
            target: target,
            testCase: displayedCase,
            expected: expected,
            actual: actual,
            passed: expected == actual,
            reason: expected == actual
                ? "Return value matched the reference answer."
                : "Returned answer did not match the reference answer."
        )
    }

    public static func normalize(_ output: String) -> String {
        var lines = output
            .replacingOccurrences(of: "\r\n", with: "\n")
            .split(separator: "\n", omittingEmptySubsequences: false)
            .map { $0.trimmingCharacters(in: .whitespaces) }

        while lines.last == "" {
            lines.removeLast()
        }

        return lines.joined(separator: "\n")
    }
}

public enum TaskCheckerError: LocalizedError {
    case invalidTaskIdentifier(String)
    case invalidCaseIndex(target: String, index: Int)
    case missingCases(target: String)

    public var errorDescription: String? {
        switch self {
        case let .invalidTaskIdentifier(value):
            return "Task identifier '\(value)' should look like 01-a or test_prep_01_a."
        case let .invalidCaseIndex(target, index):
            return "Case index \(index) is out of range for \(target)."
        case let .missingCases(target):
            return "No test cases are registered for \(target)."
        }
    }
}

public struct TokenScanner {
    private let tokens: [Substring]
    private var index: Int = 0

    public init(_ input: String) {
        tokens = input.split(whereSeparator: \.isWhitespace)
    }

    public mutating func readString() -> String {
        defer { index += 1 }
        return String(tokens[index])
    }

    public mutating func readInt() -> Int {
        Int(readString())!
    }

    public mutating func readInt64() -> Int64 {
        Int64(readString())!
    }
}

public enum TaskReferenceSolvers {
    public static func expectedOutput(for target: String, input: String) -> String {
        switch target {
        case "test_prep_01_a", "test_prep_10_a":
            return solveLongestDistinctOutput(input)
        case "test_prep_01_b":
            return solveShortestSubarrayAtLeastTargetOutput(input)
        case "test_prep_01_c":
            return solveSortedIntersectionOutput(input)
        case "test_prep_01_d":
            return solveSlidingWindowMaximumOutput(input)
        case "test_prep_02_a":
            return solveCharacterReplacementOutput(input)
        case "test_prep_02_b":
            return solveMinimumCoverOutput(input)
        case "test_prep_02_c":
            return solveAnagramWindowsOutput(input)
        case "test_prep_02_d":
            return solveAtMostTwoDistinctOutput(input)
        case "test_prep_03_a":
            return solveBalancedReactionsOutput(input)
        case "test_prep_03_b", "test_prep_10_b":
            return solveExactBudgetCountOutput(input)
        case "test_prep_03_c":
            return solveLongestZeroBalanceOutput(input)
        case "test_prep_03_d":
            return solveDivisibleSignalsOutput(input)
        case "test_prep_04_a":
            return solveStableSegmentOutput(input)
        case "test_prep_04_b":
            return solveDailyTemperaturesOutput(input)
        case "test_prep_04_c":
            return solveLargestRectangleOutput(input)
        case "test_prep_04_d":
            return solveTrappedRainWaterOutput(input)
        case "test_prep_05_a":
            return solveMergeIntervalsOutput(input)
        case "test_prep_05_b":
            return solveMeetingRoomsOutput(input)
        case "test_prep_05_c":
            return solveClosestTimestampOutput(input)
        case "test_prep_05_d":
            return solveMaximumMinimumGapOutput(input)
        case "test_prep_06_a":
            return solveCountIslandsOutput(input)
        case "test_prep_06_b", "test_prep_10_c":
            return solveShortestGridPathOutput(input)
        case "test_prep_06_c":
            return solveRottingOrangesOutput(input)
        case "test_prep_06_d":
            return solveDistanceToNearestZeroOutput(input)
        case "test_prep_07_a":
            return solveMinCostClimbOutput(input)
        case "test_prep_07_b":
            return solveHouseRobberOutput(input)
        case "test_prep_07_c":
            return solveMinimumPathSumOutput(input)
        case "test_prep_07_d":
            return solveLongestCommonSubsequenceOutput(input)
        case "test_prep_08_a":
            return solveValidBracketsOutput(input)
        case "test_prep_08_b":
            return solveSimplifyUnixPathOutput(input)
        case "test_prep_08_c":
            return solveReversePolishNotationOutput(input)
        case "test_prep_08_d":
            return solveDecodeStringOutput(input)
        case "test_prep_09_a":
            return solveSplitArrayLargestSumOutput(input)
        case "test_prep_09_b", "test_prep_10_d":
            return solveShipPackagesOutput(input)
        case "test_prep_09_c":
            return solveMinimumEatingSpeedOutput(input)
        case "test_prep_09_d":
            return solveRescueBoatsOutput(input)
        default:
            fatalError("No reference solver registered for \(target)")
        }
    }
}

extension Array where Element == Int {
    public var joinedBySpaces: String {
        map(String.init).joined(separator: " ")
    }
}

extension Array where Element == Int64 {
    public var joinedBySpaces: String {
        map(String.init).joined(separator: " ")
    }
}

public func joinedLines(_ lines: [String]) -> String {
    lines.joined(separator: "\n")
}

public func normalizedRemainder(_ value: Int64, modulo: Int64) -> Int64 {
    let remainder = value % modulo
    return remainder >= 0 ? remainder : remainder + modulo
}

public func formatOptionalWindow(_ value: (left: Int, right: Int)?) -> String {
    guard let value else { return "-1" }
    return "\(value.left) \(value.right)"
}

public func formatBoolYesNo(_ value: Bool) -> String {
    value ? "YES" : "NO"
}

public func formatIntervals(_ intervals: [(Int, Int)]) -> String {
    var lines = [String(intervals.count)]
    lines.append(contentsOf: intervals.map { "\($0.0) \($0.1)" })
    return joinedLines(lines)
}

public func formatGrid(_ grid: [[Int]]) -> String {
    joinedLines(grid.map(\.joinedBySpaces))
}
