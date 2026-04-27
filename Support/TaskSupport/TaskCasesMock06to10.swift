import test_prep_06_a
import test_prep_06_b
import test_prep_06_c
import test_prep_06_d
import test_prep_07_a
import test_prep_07_b
import test_prep_07_c
import test_prep_07_d
import test_prep_08_a
import test_prep_08_b
import test_prep_08_c
import test_prep_08_d
import test_prep_09_a
import test_prep_09_b
import test_prep_09_c
import test_prep_09_d
import test_prep_10_a
import test_prep_10_b
import test_prep_10_c
import test_prep_10_d

func mock06Cases(for target: String) -> [TaskCase] {
    switch target {
    case "test_prep_06_a":
        return [
            makeCase(name: "Sample case", rawInput: "4 5\n11000\n11010\n00101\n00111") { String(test_prep_06_a.Solution.solve(grid: ["11000", "11010", "00101", "00111"])) },
            makeCase(name: "All water", rawInput: "2 3\n000\n000") { String(test_prep_06_a.Solution.solve(grid: ["000", "000"])) },
            makeCase(name: "All land", rawInput: "2 2\n11\n11") { String(test_prep_06_a.Solution.solve(grid: ["11", "11"])) },
            makeCase(name: "Diagonal cells are separate", rawInput: "3 3\n100\n010\n001") { String(test_prep_06_a.Solution.solve(grid: ["100", "010", "001"])) },
            makeCase(name: "Single land cell", rawInput: "1 1\n1") { String(test_prep_06_a.Solution.solve(grid: ["1"])) }
        ]
    case "test_prep_06_b":
        return [
            makeCase(name: "Sample case", rawInput: "3 4\n...#\n.#..\n....") { String(test_prep_06_b.Solution.solve(grid: ["...#", ".#..", "...."])) },
            makeCase(name: "Single open cell", rawInput: "1 1\n.") { String(test_prep_06_b.Solution.solve(grid: ["." ])) },
            makeCase(name: "Blocked start", rawInput: "2 2\n#.\n..") { String(test_prep_06_b.Solution.solve(grid: ["#.", ".."])) },
            makeCase(name: "Unreachable destination", rawInput: "3 3\n..#\n###\n#..") { String(test_prep_06_b.Solution.solve(grid: ["..#", "###", "#.."])) },
            makeCase(name: "Simple maze", rawInput: "3 3\n...\n.#.\n...") { String(test_prep_06_b.Solution.solve(grid: ["...", ".#.", "..."])) }
        ]
    case "test_prep_06_c":
        return [
            makeCase(name: "Sample case", rawInput: "3 3\n2 1 1\n1 1 0\n0 1 1") { String(test_prep_06_c.Solution.solve(grid: [[2, 1, 1], [1, 1, 0], [0, 1, 1]])) },
            makeCase(name: "No fresh oranges", rawInput: "2 2\n2 0\n0 2") { String(test_prep_06_c.Solution.solve(grid: [[2, 0], [0, 2]])) },
            makeCase(name: "Impossible spread", rawInput: "3 3\n2 0 0\n0 1 0\n0 0 1") { String(test_prep_06_c.Solution.solve(grid: [[2, 0, 0], [0, 1, 0], [0, 0, 1]])) },
            makeCase(name: "Single rotten orange", rawInput: "1 1\n2") { String(test_prep_06_c.Solution.solve(grid: [[2]])) },
            makeCase(name: "All rot in one wave", rawInput: "2 2\n2 1\n1 1") { String(test_prep_06_c.Solution.solve(grid: [[2, 1], [1, 1]])) }
        ]
    case "test_prep_06_d":
        return [
            makeCase(name: "Sample case", rawInput: "3 3\n0 0 0\n0 1 0\n1 1 1") { formatGrid(test_prep_06_d.Solution.solve(grid: [[0, 0, 0], [0, 1, 0], [1, 1, 1]])) },
            makeCase(name: "All zeroes", rawInput: "2 2\n0 0\n0 0") { formatGrid(test_prep_06_d.Solution.solve(grid: [[0, 0], [0, 0]])) },
            makeCase(name: "Single corner zero", rawInput: "2 3\n0 1 1\n1 1 1") { formatGrid(test_prep_06_d.Solution.solve(grid: [[0, 1, 1], [1, 1, 1]])) },
            makeCase(name: "Single row", rawInput: "1 5\n1 0 1 1 0") { formatGrid(test_prep_06_d.Solution.solve(grid: [[1, 0, 1, 1, 0]])) },
            makeCase(name: "Centered zero", rawInput: "3 3\n1 1 1\n1 0 1\n1 1 1") { formatGrid(test_prep_06_d.Solution.solve(grid: [[1, 1, 1], [1, 0, 1], [1, 1, 1]])) }
        ]
    default:
        fatalError("Unexpected target \(target)")
    }
}

func mock07Cases(for target: String) -> [TaskCase] {
    switch target {
    case "test_prep_07_a":
        return [
            makeCase(name: "Sample case", rawInput: "3\n10 15 20") { String(test_prep_07_a.Solution.solve(costs: [10, 15, 20])) },
            makeCase(name: "Two stairs only", rawInput: "2\n1 100") { String(test_prep_07_a.Solution.solve(costs: [1, 100])) },
            makeCase(name: "Classic longer case", rawInput: "10\n1 100 1 1 1 100 1 1 100 1") { String(test_prep_07_a.Solution.solve(costs: [1, 100, 1, 1, 1, 100, 1, 1, 100, 1])) },
            makeCase(name: "Zero costs", rawInput: "4\n0 0 0 0") { String(test_prep_07_a.Solution.solve(costs: [0, 0, 0, 0])) },
            makeCase(name: "Skip expensive steps", rawInput: "5\n10 1 10 1 10") { String(test_prep_07_a.Solution.solve(costs: [10, 1, 10, 1, 10])) }
        ]
    case "test_prep_07_b":
        return [
            makeCase(name: "Sample case", rawInput: "5\n2 7 9 3 1") { String(test_prep_07_b.Solution.solve(values: [2, 7, 9, 3, 1])) },
            makeCase(name: "Single house", rawInput: "1\n9") { String(test_prep_07_b.Solution.solve(values: [9])) },
            makeCase(name: "Two houses", rawInput: "2\n2 1") { String(test_prep_07_b.Solution.solve(values: [2, 1])) },
            makeCase(name: "All zeroes", rawInput: "5\n0 0 0 0 0") { String(test_prep_07_b.Solution.solve(values: [0, 0, 0, 0, 0])) },
            makeCase(name: "Mixed best choices", rawInput: "6\n2 1 1 2 10 1") { String(test_prep_07_b.Solution.solve(values: [2, 1, 1, 2, 10, 1])) }
        ]
    case "test_prep_07_c":
        return [
            makeCase(name: "Sample case", rawInput: "3 3\n1 3 1\n1 5 1\n4 2 1") { String(test_prep_07_c.Solution.solve(grid: [[1, 3, 1], [1, 5, 1], [4, 2, 1]])) },
            makeCase(name: "Single cell", rawInput: "1 1\n7") { String(test_prep_07_c.Solution.solve(grid: [[7]])) },
            makeCase(name: "Single row", rawInput: "1 4\n1 2 3 4") { String(test_prep_07_c.Solution.solve(grid: [[1, 2, 3, 4]])) },
            makeCase(name: "Single column", rawInput: "4 1\n1\n2\n3\n4") { String(test_prep_07_c.Solution.solve(grid: [[1], [2], [3], [4]])) },
            makeCase(name: "Cheaper turning path", rawInput: "2 3\n1 100 1\n1 1 1") { String(test_prep_07_c.Solution.solve(grid: [[1, 100, 1], [1, 1, 1]])) }
        ]
    case "test_prep_07_d":
        return [
            makeCase(name: "Sample case", rawInput: "abcde\nace") { String(test_prep_07_d.Solution.solve(first: "abcde", second: "ace")) },
            makeCase(name: "Identical strings", rawInput: "abc\nabc") { String(test_prep_07_d.Solution.solve(first: "abc", second: "abc")) },
            makeCase(name: "No common subsequence", rawInput: "abc\ndef") { String(test_prep_07_d.Solution.solve(first: "abc", second: "def")) },
            makeCase(name: "Non-contiguous subsequence", rawInput: "axbycz\nabc") { String(test_prep_07_d.Solution.solve(first: "axbycz", second: "abc")) },
            makeCase(name: "Repeated characters", rawInput: "aaaa\naa") { String(test_prep_07_d.Solution.solve(first: "aaaa", second: "aa")) }
        ]
    default:
        fatalError("Unexpected target \(target)")
    }
}

func mock08Cases(for target: String) -> [TaskCase] {
    switch target {
    case "test_prep_08_a":
        return [
            makeCase(name: "Sample case", rawInput: "([]){}") { formatBoolYesNo(test_prep_08_a.Solution.solve(text: "([]){}")) },
            makeCase(name: "Simple pair", rawInput: "()") { formatBoolYesNo(test_prep_08_a.Solution.solve(text: "()")) },
            makeCase(name: "Mismatch", rawInput: "(]") { formatBoolYesNo(test_prep_08_a.Solution.solve(text: "(]")) },
            makeCase(name: "Wrong order", rawInput: "([)]") { formatBoolYesNo(test_prep_08_a.Solution.solve(text: "([)]")) },
            makeCase(name: "Nested valid structure", rawInput: "{[()()][]}") { formatBoolYesNo(test_prep_08_a.Solution.solve(text: "{[()()][]}")) }
        ]
    case "test_prep_08_b":
        return [
            makeCase(name: "Sample case", rawInput: "/a/./b/../../c/") { test_prep_08_b.Solution.solve(path: "/a/./b/../../c/") },
            makeCase(name: "Root path", rawInput: "/") { test_prep_08_b.Solution.solve(path: "/") },
            makeCase(name: "Multiple slashes", rawInput: "/home//foo/") { test_prep_08_b.Solution.solve(path: "/home//foo/") },
            makeCase(name: "Cannot go above root", rawInput: "/../") { test_prep_08_b.Solution.solve(path: "/../") },
            makeCase(name: "Complex path", rawInput: "/a//b////c/d//././/..") { test_prep_08_b.Solution.solve(path: "/a//b////c/d//././/..") }
        ]
    case "test_prep_08_c":
        return [
            makeCase(name: "Sample case", rawInput: "5\n2 1 + 3 *") { String(test_prep_08_c.Solution.solve(tokens: ["2", "1", "+", "3", "*"])) },
            makeCase(name: "Single number", rawInput: "1\n42") { String(test_prep_08_c.Solution.solve(tokens: ["42"])) },
            makeCase(name: "Negative result", rawInput: "3\n2 5 -") { String(test_prep_08_c.Solution.solve(tokens: ["2", "5", "-"])) },
            makeCase(name: "Division truncates toward zero", rawInput: "3\n7 3 /") { String(test_prep_08_c.Solution.solve(tokens: ["7", "3", "/"])) },
            makeCase(name: "Complex expression", rawInput: "13\n10 6 9 3 + -11 * / * 17 + 5 +") { String(test_prep_08_c.Solution.solve(tokens: ["10", "6", "9", "3", "+", "-11", "*", "/", "*", "17", "+", "5", "+"])) }
        ]
    case "test_prep_08_d":
        return [
            makeCase(name: "Sample case", rawInput: "3[a2[c]]") { test_prep_08_d.Solution.solve(text: "3[a2[c]]") },
            makeCase(name: "Simple repeat", rawInput: "3[a]") { test_prep_08_d.Solution.solve(text: "3[a]") },
            makeCase(name: "Nested repeat", rawInput: "2[ab3[c]]") { test_prep_08_d.Solution.solve(text: "2[ab3[c]]") },
            makeCase(name: "Multi-digit count", rawInput: "10[a]") { test_prep_08_d.Solution.solve(text: "10[a]") },
            makeCase(name: "Mixed plain text", rawInput: "x2[y]z") { test_prep_08_d.Solution.solve(text: "x2[y]z") }
        ]
    default:
        fatalError("Unexpected target \(target)")
    }
}

func mock09Cases(for target: String) -> [TaskCase] {
    switch target {
    case "test_prep_09_a":
        return [
            makeCase(name: "Sample case", rawInput: "5 2\n7 2 5 10 8") { String(test_prep_09_a.Solution.solve(values: [7, 2, 5, 10, 8], parts: 2)) },
            makeCase(name: "Single partition", rawInput: "4 1\n1 2 3 4") { String(test_prep_09_a.Solution.solve(values: [1, 2, 3, 4], parts: 1)) },
            makeCase(name: "One element per partition", rawInput: "4 4\n1 2 3 4") { String(test_prep_09_a.Solution.solve(values: [1, 2, 3, 4], parts: 4)) },
            makeCase(name: "Single element array", rawInput: "1 1\n9") { String(test_prep_09_a.Solution.solve(values: [9], parts: 1)) },
            makeCase(name: "Uneven partitioning", rawInput: "5 3\n2 3 1 2 4") { String(test_prep_09_a.Solution.solve(values: [2, 3, 1, 2, 4], parts: 3)) }
        ]
    case "test_prep_09_b":
        return [
            makeCase(name: "Sample case", rawInput: "10 5\n1 2 3 4 5 6 7 8 9 10") { String(test_prep_09_b.Solution.solve(weights: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], days: 5)) },
            makeCase(name: "One day only", rawInput: "5 1\n1 2 3 4 5") { String(test_prep_09_b.Solution.solve(weights: [1, 2, 3, 4, 5], days: 1)) },
            makeCase(name: "One package per day", rawInput: "5 5\n1 2 3 4 5") { String(test_prep_09_b.Solution.solve(weights: [1, 2, 3, 4, 5], days: 5)) },
            makeCase(name: "Single package", rawInput: "1 1\n7") { String(test_prep_09_b.Solution.solve(weights: [7], days: 1)) },
            makeCase(name: "Tricky distribution", rawInput: "6 4\n3 2 2 4 1 4") { String(test_prep_09_b.Solution.solve(weights: [3, 2, 2, 4, 1, 4], days: 4)) }
        ]
    case "test_prep_09_c":
        return [
            makeCase(name: "Sample case", rawInput: "4 8\n3 6 7 11") { String(test_prep_09_c.Solution.solve(piles: [3, 6, 7, 11], hours: 8)) },
            makeCase(name: "Single pile", rawInput: "1 5\n20") { String(test_prep_09_c.Solution.solve(piles: [20], hours: 5)) },
            makeCase(name: "Speed one is enough", rawInput: "4 20\n1 1 1 1") { String(test_prep_09_c.Solution.solve(piles: [1, 1, 1, 1], hours: 20)) },
            makeCase(name: "Need maximum pile speed", rawInput: "3 3\n9 8 7") { String(test_prep_09_c.Solution.solve(piles: [9, 8, 7], hours: 3)) },
            makeCase(name: "Mixed piles", rawInput: "5 8\n30 11 23 4 20") { String(test_prep_09_c.Solution.solve(piles: [30, 11, 23, 4, 20], hours: 8)) }
        ]
    case "test_prep_09_d":
        return [
            makeCase(name: "Sample case", rawInput: "4 3\n3 2 2 1") { String(test_prep_09_d.Solution.solve(weights: [3, 2, 2, 1], limit: 3)) },
            makeCase(name: "Single person", rawInput: "1 5\n4") { String(test_prep_09_d.Solution.solve(weights: [4], limit: 5)) },
            makeCase(name: "All can be paired", rawInput: "4 5\n1 2 2 3") { String(test_prep_09_d.Solution.solve(weights: [1, 2, 2, 3], limit: 5)) },
            makeCase(name: "No one can pair", rawInput: "4 3\n3 3 3 3") { String(test_prep_09_d.Solution.solve(weights: [3, 3, 3, 3], limit: 3)) },
            makeCase(name: "Duplicate weights", rawInput: "5 6\n3 3 3 3 3") { String(test_prep_09_d.Solution.solve(weights: [3, 3, 3, 3, 3], limit: 6)) }
        ]
    default:
        fatalError("Unexpected target \(target)")
    }
}

func mock10Cases(for target: String) -> [TaskCase] {
    switch target {
    case "test_prep_10_a":
        return [
            makeCase(name: "Sample case", rawInput: "6\n1 2 3 1 2 4") { String(test_prep_10_a.Solution.solve(values: [1, 2, 3, 1, 2, 4])) },
            makeCase(name: "Single value", rawInput: "1\n5") { String(test_prep_10_a.Solution.solve(values: [5])) },
            makeCase(name: "All same values", rawInput: "4\n8 8 8 8") { String(test_prep_10_a.Solution.solve(values: [8, 8, 8, 8])) },
            makeCase(name: "All distinct values", rawInput: "5\n9 8 7 6 5") { String(test_prep_10_a.Solution.solve(values: [9, 8, 7, 6, 5])) },
            makeCase(name: "Mixed duplicates", rawInput: "8\n1 2 1 2 3 4 3 5") { String(test_prep_10_a.Solution.solve(values: [1, 2, 1, 2, 3, 4, 3, 5])) }
        ]
    case "test_prep_10_b":
        return [
            makeCase(name: "Sample case", rawInput: "5 3\n1 2 1 -1 0") { String(test_prep_10_b.Solution.solve(values: [1, 2, 1, -1, 0], target: 3)) },
            makeCase(name: "Zero target", rawInput: "3 0\n0 0 0") { String(test_prep_10_b.Solution.solve(values: [0, 0, 0], target: 0)) },
            makeCase(name: "Negative values", rawInput: "5 2\n2 -1 1 2 -2") { String(test_prep_10_b.Solution.solve(values: [2, -1, 1, 2, -2], target: 2)) },
            makeCase(name: "Single matching element", rawInput: "1 -5\n-5") { String(test_prep_10_b.Solution.solve(values: [-5], target: -5)) },
            makeCase(name: "No matching subarray", rawInput: "4 50\n1 2 3 4") { String(test_prep_10_b.Solution.solve(values: [1, 2, 3, 4], target: 50)) }
        ]
    case "test_prep_10_c":
        return [
            makeCase(name: "Sample case", rawInput: "4 4\n....\n.##.\n....\n...#") { String(test_prep_10_c.Solution.solve(grid: ["....", ".##.", "....", "...#"])) },
            makeCase(name: "Single open cell", rawInput: "1 1\n.") { String(test_prep_10_c.Solution.solve(grid: ["." ])) },
            makeCase(name: "Blocked destination", rawInput: "2 2\n..\n.#") { String(test_prep_10_c.Solution.solve(grid: ["..", ".#"])) },
            makeCase(name: "Reachable grid", rawInput: "3 4\n...#\n.#..\n....") { String(test_prep_10_c.Solution.solve(grid: ["...#", ".#..", "...."])) },
            makeCase(name: "Corridor path", rawInput: "3 5\n.....\n###..\n.....") { String(test_prep_10_c.Solution.solve(grid: [".....", "###..", "....."])) }
        ]
    case "test_prep_10_d":
        return [
            makeCase(name: "Sample case", rawInput: "6 3\n3 2 2 4 1 4") { String(test_prep_10_d.Solution.solve(weights: [3, 2, 2, 4, 1, 4], days: 3)) },
            makeCase(name: "One day only", rawInput: "4 1\n1 2 3 4") { String(test_prep_10_d.Solution.solve(weights: [1, 2, 3, 4], days: 1)) },
            makeCase(name: "One package per day", rawInput: "4 4\n1 2 3 4") { String(test_prep_10_d.Solution.solve(weights: [1, 2, 3, 4], days: 4)) },
            makeCase(name: "Single package", rawInput: "1 1\n10") { String(test_prep_10_d.Solution.solve(weights: [10], days: 1)) },
            makeCase(name: "Equal weights", rawInput: "5 2\n5 5 5 5 5") { String(test_prep_10_d.Solution.solve(weights: [5, 5, 5, 5, 5], days: 2)) }
        ]
    default:
        fatalError("Unexpected target \(target)")
    }
}
