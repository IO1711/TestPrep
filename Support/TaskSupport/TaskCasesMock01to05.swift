import test_prep_01_a
import test_prep_01_b
import test_prep_01_c
import test_prep_01_d
import test_prep_02_a
import test_prep_02_b
import test_prep_02_c
import test_prep_02_d
import test_prep_03_a
import test_prep_03_b
import test_prep_03_c
import test_prep_03_d
import test_prep_04_a
import test_prep_04_b
import test_prep_04_c
import test_prep_04_d
import test_prep_05_a
import test_prep_05_b
import test_prep_05_c
import test_prep_05_d

func makeCase(name: String, rawInput: String, runActual: @escaping () -> String) -> TaskCase {
    TaskCase(name: name, rawInput: rawInput, displayInput: rawInput, runActual: runActual)
}

func mock01Cases(for target: String) -> [TaskCase] {
    switch target {
    case "test_prep_01_a":
        return [
            makeCase(name: "Sample case", rawInput: "8\n1 2 1 3 4 3 5 6") { String(test_prep_01_a.Solution.solve(values: [1, 2, 1, 3, 4, 3, 5, 6])) },
            makeCase(name: "Single value", rawInput: "1\n42") { String(test_prep_01_a.Solution.solve(values: [42])) },
            makeCase(name: "All equal values", rawInput: "5\n7 7 7 7 7") { String(test_prep_01_a.Solution.solve(values: [7, 7, 7, 7, 7])) },
            makeCase(name: "All unique values", rawInput: "6\n1 2 3 4 5 6") { String(test_prep_01_a.Solution.solve(values: [1, 2, 3, 4, 5, 6])) },
            makeCase(name: "Window jump case", rawInput: "7\n7 1 2 3 1 4 5") { String(test_prep_01_a.Solution.solve(values: [7, 1, 2, 3, 1, 4, 5])) }
        ]
    case "test_prep_01_b":
        return [
            makeCase(name: "Sample case", rawInput: "8 15\n5 1 3 5 10 7 4 9") { String(test_prep_01_b.Solution.solve(values: [5, 1, 3, 5, 10, 7, 4, 9], target: 15)) },
            makeCase(name: "Single element answer", rawInput: "1 5\n5") { String(test_prep_01_b.Solution.solve(values: [5], target: 5)) },
            makeCase(name: "No valid subarray", rawInput: "4 100\n1 2 3 4") { String(test_prep_01_b.Solution.solve(values: [1, 2, 3, 4], target: 100)) },
            makeCase(name: "Whole array needed", rawInput: "4 10\n1 2 3 4") { String(test_prep_01_b.Solution.solve(values: [1, 2, 3, 4], target: 10)) },
            makeCase(name: "Middle element best", rawInput: "6 8\n1 1 8 1 1 1") { String(test_prep_01_b.Solution.solve(values: [1, 1, 8, 1, 1, 1], target: 8)) }
        ]
    case "test_prep_01_c":
        return [
            makeCase(name: "Sample case", rawInput: "5 6\n1 2 2 5 9\n2 2 2 5 8 9") {
                let result = test_prep_01_c.Solution.solve(first: [1, 2, 2, 5, 9], second: [2, 2, 2, 5, 8, 9])
                return result.isEmpty ? "EMPTY" : result.joinedBySpaces
            },
            makeCase(name: "Empty intersection", rawInput: "3 3\n1 2 3\n4 5 6") {
                let result = test_prep_01_c.Solution.solve(first: [1, 2, 3], second: [4, 5, 6])
                return result.isEmpty ? "EMPTY" : result.joinedBySpaces
            },
            makeCase(name: "Multiplicity is preserved", rawInput: "4 3\n2 2 2 2\n2 2 2") {
                let result = test_prep_01_c.Solution.solve(first: [2, 2, 2, 2], second: [2, 2, 2])
                return result.isEmpty ? "EMPTY" : result.joinedBySpaces
            },
            makeCase(name: "Single element against long array", rawInput: "1 5\n5\n1 2 5 5 9") {
                let result = test_prep_01_c.Solution.solve(first: [5], second: [1, 2, 5, 5, 9])
                return result.isEmpty ? "EMPTY" : result.joinedBySpaces
            },
            makeCase(name: "Repeated values", rawInput: "6 5\n1 1 2 3 5 8\n1 1 1 2 8") {
                let result = test_prep_01_c.Solution.solve(first: [1, 1, 2, 3, 5, 8], second: [1, 1, 1, 2, 8])
                return result.isEmpty ? "EMPTY" : result.joinedBySpaces
            }
        ]
    case "test_prep_01_d":
        return [
            makeCase(name: "Sample case", rawInput: "8 3\n1 3 -1 -3 5 3 6 7") { test_prep_01_d.Solution.solve(values: [1, 3, -1, -3, 5, 3, 6, 7], windowSize: 3).joinedBySpaces },
            makeCase(name: "Window size one", rawInput: "5 1\n4 2 9 1 7") { test_prep_01_d.Solution.solve(values: [4, 2, 9, 1, 7], windowSize: 1).joinedBySpaces },
            makeCase(name: "Window size all", rawInput: "5 5\n4 2 9 1 7") { test_prep_01_d.Solution.solve(values: [4, 2, 9, 1, 7], windowSize: 5).joinedBySpaces },
            makeCase(name: "Negative values", rawInput: "6 2\n-5 -1 -3 -4 -2 -6") { test_prep_01_d.Solution.solve(values: [-5, -1, -3, -4, -2, -6], windowSize: 2).joinedBySpaces },
            makeCase(name: "Duplicate values", rawInput: "7 3\n2 2 2 1 1 3 3") { test_prep_01_d.Solution.solve(values: [2, 2, 2, 1, 1, 3, 3], windowSize: 3).joinedBySpaces }
        ]
    default:
        fatalError("Unexpected target \(target)")
    }
}

func mock02Cases(for target: String) -> [TaskCase] {
    switch target {
    case "test_prep_02_a":
        return [
            makeCase(name: "Sample case", rawInput: "AABABBA\n1") { String(test_prep_02_a.Solution.solve(text: "AABABBA", maxChanges: 1)) },
            makeCase(name: "Zero changes allowed", rawInput: "ABCA\n0") { String(test_prep_02_a.Solution.solve(text: "ABCA", maxChanges: 0)) },
            makeCase(name: "Already uniform", rawInput: "AAAA\n2") { String(test_prep_02_a.Solution.solve(text: "AAAA", maxChanges: 2)) },
            makeCase(name: "Can replace whole string", rawInput: "ABCDE\n4") { String(test_prep_02_a.Solution.solve(text: "ABCDE", maxChanges: 4)) },
            makeCase(name: "Alternating characters", rawInput: "ABAB\n2") { String(test_prep_02_a.Solution.solve(text: "ABAB", maxChanges: 2)) }
        ]
    case "test_prep_02_b":
        return [
            makeCase(name: "Sample case", rawInput: "abbcbcba\nabc") { formatOptionalWindow(test_prep_02_b.Solution.solve(source: "abbcbcba", target: "abc")) },
            makeCase(name: "Exact single character cover", rawInput: "a\na") { formatOptionalWindow(test_prep_02_b.Solution.solve(source: "a", target: "a")) },
            makeCase(name: "No possible cover", rawInput: "abc\nd") { formatOptionalWindow(test_prep_02_b.Solution.solve(source: "abc", target: "d")) },
            makeCase(name: "Repeated requirement", rawInput: "aaabcbc\naabc") { formatOptionalWindow(test_prep_02_b.Solution.solve(source: "aaabcbc", target: "aabc")) },
            makeCase(name: "Leftmost minimum window", rawInput: "abcabc\ncab") { formatOptionalWindow(test_prep_02_b.Solution.solve(source: "abcabc", target: "cab")) }
        ]
    case "test_prep_02_c":
        return [
            makeCase(name: "Sample case", rawInput: "cbaebabacd\nabc") { String(test_prep_02_c.Solution.solve(source: "cbaebabacd", target: "abc")) },
            makeCase(name: "Target longer than source", rawInput: "ab\nabc") { String(test_prep_02_c.Solution.solve(source: "ab", target: "abc")) },
            makeCase(name: "Exact match window", rawInput: "abc\nabc") { String(test_prep_02_c.Solution.solve(source: "abc", target: "abc")) },
            makeCase(name: "Repeated characters", rawInput: "aaaaa\naa") { String(test_prep_02_c.Solution.solve(source: "aaaaa", target: "aa")) },
            makeCase(name: "No anagrams", rawInput: "abcdef\ngh") { String(test_prep_02_c.Solution.solve(source: "abcdef", target: "gh")) }
        ]
    case "test_prep_02_d":
        return [
            makeCase(name: "Sample case", rawInput: "7\n1 2 1 2 3 2 2") { String(test_prep_02_d.Solution.solve(values: [1, 2, 1, 2, 3, 2, 2])) },
            makeCase(name: "Single topic only", rawInput: "5\n9 9 9 9 9") { String(test_prep_02_d.Solution.solve(values: [9, 9, 9, 9, 9])) },
            makeCase(name: "Exactly two topics", rawInput: "6\n1 2 1 2 1 2") { String(test_prep_02_d.Solution.solve(values: [1, 2, 1, 2, 1, 2])) },
            makeCase(name: "Third topic appears late", rawInput: "7\n1 1 2 2 2 3 3") { String(test_prep_02_d.Solution.solve(values: [1, 1, 2, 2, 2, 3, 3])) },
            makeCase(name: "Mixed sequence", rawInput: "8\n1 2 3 2 2 1 1 4") { String(test_prep_02_d.Solution.solve(values: [1, 2, 3, 2, 2, 1, 1, 4])) }
        ]
    default:
        fatalError("Unexpected target \(target)")
    }
}

func mock03Cases(for target: String) -> [TaskCase] {
    switch target {
    case "test_prep_03_a":
        return [
            makeCase(name: "Sample case", rawInput: "+-+-") { String(test_prep_03_a.Solution.solve(text: "+-+-")) },
            makeCase(name: "Single character", rawInput: "+") { String(test_prep_03_a.Solution.solve(text: "+")) },
            makeCase(name: "Simple balanced string", rawInput: "+-") { String(test_prep_03_a.Solution.solve(text: "+-")) },
            makeCase(name: "All same characters", rawInput: "++++") { String(test_prep_03_a.Solution.solve(text: "++++")) },
            makeCase(name: "Mixed pattern", rawInput: "++--+-") { String(test_prep_03_a.Solution.solve(text: "++--+-")) }
        ]
    case "test_prep_03_b":
        return [
            makeCase(name: "Sample case", rawInput: "5 3\n1 2 3 -2 2") { String(test_prep_03_b.Solution.solve(values: [1, 2, 3, -2, 2], target: 3)) },
            makeCase(name: "Single matching element", rawInput: "1 5\n5") { String(test_prep_03_b.Solution.solve(values: [5], target: 5)) },
            makeCase(name: "All zeroes target zero", rawInput: "4 0\n0 0 0 0") { String(test_prep_03_b.Solution.solve(values: [0, 0, 0, 0], target: 0)) },
            makeCase(name: "Negative values", rawInput: "5 0\n1 -1 2 -2 3") { String(test_prep_03_b.Solution.solve(values: [1, -1, 2, -2, 3], target: 0)) },
            makeCase(name: "No matching subarray", rawInput: "4 100\n1 2 3 4") { String(test_prep_03_b.Solution.solve(values: [1, 2, 3, 4], target: 100)) }
        ]
    case "test_prep_03_c":
        return [
            makeCase(name: "Sample case", rawInput: "8\n1 2 -3 3 -1 -2 4 -4") { String(test_prep_03_c.Solution.solve(values: [1, 2, -3, 3, -1, -2, 4, -4])) },
            makeCase(name: "No zero sum subarray", rawInput: "4\n1 2 3 4") { String(test_prep_03_c.Solution.solve(values: [1, 2, 3, 4])) },
            makeCase(name: "Single zero", rawInput: "1\n0") { String(test_prep_03_c.Solution.solve(values: [0])) },
            makeCase(name: "Zero sum in the middle", rawInput: "5\n3 4 -7 2 2") { String(test_prep_03_c.Solution.solve(values: [3, 4, -7, 2, 2])) },
            makeCase(name: "Repeated prefix sums", rawInput: "6\n1 -1 1 -1 1 -1") { String(test_prep_03_c.Solution.solve(values: [1, -1, 1, -1, 1, -1])) }
        ]
    case "test_prep_03_d":
        return [
            makeCase(name: "Sample case", rawInput: "6 5\n4 5 0 -2 -3 1") { String(test_prep_03_d.Solution.solve(values: [4, 5, 0, -2, -3, 1], divisor: 5)) },
            makeCase(name: "Single divisible element", rawInput: "1 3\n6") { String(test_prep_03_d.Solution.solve(values: [6], divisor: 3)) },
            makeCase(name: "Negative numbers", rawInput: "5 4\n-1 2 3 -4 5") { String(test_prep_03_d.Solution.solve(values: [-1, 2, 3, -4, 5], divisor: 4)) },
            makeCase(name: "All zeroes", rawInput: "4 7\n0 0 0 0") { String(test_prep_03_d.Solution.solve(values: [0, 0, 0, 0], divisor: 7)) },
            makeCase(name: "No divisible subarray", rawInput: "3 5\n1 1 1") { String(test_prep_03_d.Solution.solve(values: [1, 1, 1], divisor: 5)) }
        ]
    default:
        fatalError("Unexpected target \(target)")
    }
}

func mock04Cases(for target: String) -> [TaskCase] {
    switch target {
    case "test_prep_04_a":
        return [
            makeCase(name: "Sample case", rawInput: "8 2\n4 5 5 6 7 3 4 5") { String(test_prep_04_a.Solution.solve(values: [4, 5, 5, 6, 7, 3, 4, 5], limit: 2)) },
            makeCase(name: "Zero limit all equal", rawInput: "5 0\n3 3 3 3 3") { String(test_prep_04_a.Solution.solve(values: [3, 3, 3, 3, 3], limit: 0)) },
            makeCase(name: "Single element", rawInput: "1 10\n7") { String(test_prep_04_a.Solution.solve(values: [7], limit: 10)) },
            makeCase(name: "Whole array valid", rawInput: "5 10\n1 4 7 2 6") { String(test_prep_04_a.Solution.solve(values: [1, 4, 7, 2, 6], limit: 10)) },
            makeCase(name: "Window needs shrinking", rawInput: "6 3\n1 5 6 7 2 3") { String(test_prep_04_a.Solution.solve(values: [1, 5, 6, 7, 2, 3], limit: 3)) }
        ]
    case "test_prep_04_b":
        return [
            makeCase(name: "Sample case", rawInput: "8\n73 74 75 71 69 72 76 73") { test_prep_04_b.Solution.solve(temperatures: [73, 74, 75, 71, 69, 72, 76, 73]).joinedBySpaces },
            makeCase(name: "Single day", rawInput: "1\n42") { test_prep_04_b.Solution.solve(temperatures: [42]).joinedBySpaces },
            makeCase(name: "Strictly decreasing", rawInput: "5\n5 4 3 2 1") { test_prep_04_b.Solution.solve(temperatures: [5, 4, 3, 2, 1]).joinedBySpaces },
            makeCase(name: "Strictly increasing", rawInput: "5\n1 2 3 4 5") { test_prep_04_b.Solution.solve(temperatures: [1, 2, 3, 4, 5]).joinedBySpaces },
            makeCase(name: "Duplicate temperatures", rawInput: "6\n30 30 31 30 32 32") { test_prep_04_b.Solution.solve(temperatures: [30, 30, 31, 30, 32, 32]).joinedBySpaces }
        ]
    case "test_prep_04_c":
        return [
            makeCase(name: "Sample case", rawInput: "6\n2 1 5 6 2 3") { String(test_prep_04_c.Solution.solve(heights: [2, 1, 5, 6, 2, 3])) },
            makeCase(name: "Single bar", rawInput: "1\n7") { String(test_prep_04_c.Solution.solve(heights: [7])) },
            makeCase(name: "All equal bars", rawInput: "4\n3 3 3 3") { String(test_prep_04_c.Solution.solve(heights: [3, 3, 3, 3])) },
            makeCase(name: "Increasing heights", rawInput: "5\n1 2 3 4 5") { String(test_prep_04_c.Solution.solve(heights: [1, 2, 3, 4, 5])) },
            makeCase(name: "Decreasing heights", rawInput: "5\n5 4 3 2 1") { String(test_prep_04_c.Solution.solve(heights: [5, 4, 3, 2, 1])) }
        ]
    case "test_prep_04_d":
        return [
            makeCase(name: "Sample case", rawInput: "12\n0 1 0 2 1 0 1 3 2 1 2 1") { String(test_prep_04_d.Solution.solve(heights: [0, 1, 0, 2, 1, 0, 1, 3, 2, 1, 2, 1])) },
            makeCase(name: "Single bar", rawInput: "1\n5") { String(test_prep_04_d.Solution.solve(heights: [5])) },
            makeCase(name: "Flat surface", rawInput: "5\n2 2 2 2 2") { String(test_prep_04_d.Solution.solve(heights: [2, 2, 2, 2, 2])) },
            makeCase(name: "Simple bowl", rawInput: "3\n3 0 3") { String(test_prep_04_d.Solution.solve(heights: [3, 0, 3])) },
            makeCase(name: "Multiple bowls", rawInput: "6\n4 1 3 1 5 2") { String(test_prep_04_d.Solution.solve(heights: [4, 1, 3, 1, 5, 2])) }
        ]
    default:
        fatalError("Unexpected target \(target)")
    }
}

func mock05Cases(for target: String) -> [TaskCase] {
    switch target {
    case "test_prep_05_a":
        return [
            makeCase(name: "Sample case", rawInput: "4\n1 3\n2 6\n8 10\n15 18") { formatIntervals(test_prep_05_a.Solution.solve(intervals: [(1, 3), (2, 6), (8, 10), (15, 18)])) },
            makeCase(name: "Single interval", rawInput: "1\n5 9") { formatIntervals(test_prep_05_a.Solution.solve(intervals: [(5, 9)])) },
            makeCase(name: "Touching closed intervals merge", rawInput: "3\n1 2\n2 3\n4 5") { formatIntervals(test_prep_05_a.Solution.solve(intervals: [(1, 2), (2, 3), (4, 5)])) },
            makeCase(name: "Nested intervals", rawInput: "4\n1 10\n2 3\n4 8\n9 10") { formatIntervals(test_prep_05_a.Solution.solve(intervals: [(1, 10), (2, 3), (4, 8), (9, 10)])) },
            makeCase(name: "Unsorted input", rawInput: "5\n8 9\n1 4\n2 6\n15 18\n17 20") { formatIntervals(test_prep_05_a.Solution.solve(intervals: [(8, 9), (1, 4), (2, 6), (15, 18), (17, 20)])) }
        ]
    case "test_prep_05_b":
        return [
            makeCase(name: "Sample case", rawInput: "3\n0 30\n5 10\n15 20") { String(test_prep_05_b.Solution.solve(meetings: [(0, 30), (5, 10), (15, 20)])) },
            makeCase(name: "Single meeting", rawInput: "1\n0 1") { String(test_prep_05_b.Solution.solve(meetings: [(0, 1)])) },
            makeCase(name: "Touching meetings reuse room", rawInput: "3\n0 1\n1 2\n2 3") { String(test_prep_05_b.Solution.solve(meetings: [(0, 1), (1, 2), (2, 3)])) },
            makeCase(name: "All overlap", rawInput: "4\n0 10\n1 9\n2 8\n3 7") { String(test_prep_05_b.Solution.solve(meetings: [(0, 10), (1, 9), (2, 8), (3, 7)])) },
            makeCase(name: "Mixed overlap", rawInput: "4\n1 4\n4 5\n2 6\n7 8") { String(test_prep_05_b.Solution.solve(meetings: [(1, 4), (4, 5), (2, 6), (7, 8)])) }
        ]
    case "test_prep_05_c":
        return [
            makeCase(name: "Sample case", rawInput: "5\n1 4 6 8 10\n4\n0 5 7 11") { joinedLines(test_prep_05_c.Solution.solve(values: [1, 4, 6, 8, 10], queries: [0, 5, 7, 11]).map(String.init)) },
            makeCase(name: "Single value array", rawInput: "1\n5\n4\n1 5 6 10") { joinedLines(test_prep_05_c.Solution.solve(values: [5], queries: [1, 5, 6, 10]).map(String.init)) },
            makeCase(name: "Exact matches", rawInput: "4\n2 4 6 8\n4\n2 4 6 8") { joinedLines(test_prep_05_c.Solution.solve(values: [2, 4, 6, 8], queries: [2, 4, 6, 8]).map(String.init)) },
            makeCase(name: "Tie chooses smaller value", rawInput: "2\n4 6\n3\n5 1 9") { joinedLines(test_prep_05_c.Solution.solve(values: [4, 6], queries: [5, 1, 9]).map(String.init)) },
            makeCase(name: "Negative queries", rawInput: "5\n-10 -3 0 7 20\n4\n-4 -2 3 100") { joinedLines(test_prep_05_c.Solution.solve(values: [-10, -3, 0, 7, 20], queries: [-4, -2, 3, 100]).map(String.init)) }
        ]
    case "test_prep_05_d":
        return [
            makeCase(name: "Sample case", rawInput: "5 3\n1 2 8 12 17") { String(test_prep_05_d.Solution.solve(positions: [1, 2, 8, 12, 17], offices: 3)) },
            makeCase(name: "Two offices uses endpoints", rawInput: "4 2\n1 4 8 12") { String(test_prep_05_d.Solution.solve(positions: [1, 4, 8, 12], offices: 2)) },
            makeCase(name: "Choose every position", rawInput: "5 5\n1 2 4 8 16") { String(test_prep_05_d.Solution.solve(positions: [1, 2, 4, 8, 16], offices: 5)) },
            makeCase(name: "Negative and unsorted positions", rawInput: "5 3\n10 -5 0 20 7") { String(test_prep_05_d.Solution.solve(positions: [10, -5, 0, 20, 7], offices: 3)) },
            makeCase(name: "Clustered positions", rawInput: "6 4\n1 2 3 100 101 102") { String(test_prep_05_d.Solution.solve(positions: [1, 2, 3, 100, 101, 102], offices: 4)) }
        ]
    default:
        fatalError("Unexpected target \(target)")
    }
}
