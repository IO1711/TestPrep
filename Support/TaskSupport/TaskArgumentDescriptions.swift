public enum TaskArgumentDescriptions {
    public static func description(for target: String, rawInput: String, fallback: String) -> String {
        var scanner = TokenScanner(rawInput)

        switch target {
        case "test_prep_01_a", "test_prep_10_a":
            let count = scanner.readInt()
            let values = readIntArray(&scanner, count: count)
            return lines([labeled("values", values)])
        case "test_prep_01_b":
            let count = scanner.readInt()
            let targetValue = scanner.readInt64()
            let values = readIntArray(&scanner, count: count)
            return lines([
                labeled("values", values),
                labeled("target", targetValue)
            ])
        case "test_prep_01_c":
            let firstCount = scanner.readInt()
            let secondCount = scanner.readInt()
            let first = readIntArray(&scanner, count: firstCount)
            let second = readIntArray(&scanner, count: secondCount)
            return lines([
                labeled("first", first),
                labeled("second", second)
            ])
        case "test_prep_01_d":
            let count = scanner.readInt()
            let windowSize = scanner.readInt()
            let values = readIntArray(&scanner, count: count)
            return lines([
                labeled("values", values),
                labeled("windowSize", windowSize)
            ])
        case "test_prep_02_a":
            let text = scanner.readString()
            let maxChanges = scanner.readInt()
            return lines([
                labeled("text", text),
                labeled("maxChanges", maxChanges)
            ])
        case "test_prep_02_b", "test_prep_02_c":
            let source = scanner.readString()
            let targetText = scanner.readString()
            return lines([
                labeled("source", source),
                labeled("target", targetText)
            ])
        case "test_prep_02_d":
            let count = scanner.readInt()
            let values = readIntArray(&scanner, count: count)
            return lines([labeled("values", values)])
        case "test_prep_03_a":
            let text = scanner.readString()
            return lines([labeled("text", text)])
        case "test_prep_03_b", "test_prep_10_b":
            let count = scanner.readInt()
            let targetValue = scanner.readInt64()
            let values = readIntArray(&scanner, count: count)
            return lines([
                labeled("values", values),
                labeled("target", targetValue)
            ])
        case "test_prep_03_c":
            let count = scanner.readInt()
            let values = readIntArray(&scanner, count: count)
            return lines([labeled("values", values)])
        case "test_prep_03_d":
            let count = scanner.readInt()
            let divisor = scanner.readInt64()
            let values = readIntArray(&scanner, count: count)
            return lines([
                labeled("values", values),
                labeled("divisor", divisor)
            ])
        case "test_prep_04_a":
            let count = scanner.readInt()
            let limit = scanner.readInt()
            let values = readIntArray(&scanner, count: count)
            return lines([
                labeled("values", values),
                labeled("limit", limit)
            ])
        case "test_prep_04_b":
            let count = scanner.readInt()
            let temperatures = readIntArray(&scanner, count: count)
            return lines([labeled("temperatures", temperatures)])
        case "test_prep_04_c", "test_prep_04_d":
            let count = scanner.readInt()
            let heights = readIntArray(&scanner, count: count)
            return lines([labeled("heights", heights)])
        case "test_prep_05_a":
            let count = scanner.readInt()
            let intervals = readPairs(&scanner, count: count)
            return lines([labeled("intervals", intervals)])
        case "test_prep_05_b":
            let count = scanner.readInt()
            let meetings = readPairs(&scanner, count: count)
            return lines([labeled("meetings", meetings)])
        case "test_prep_05_c":
            let valueCount = scanner.readInt()
            let values = readIntArray(&scanner, count: valueCount)
            let queryCount = scanner.readInt()
            let queries = readIntArray(&scanner, count: queryCount)
            return lines([
                labeled("values", values),
                labeled("queries", queries)
            ])
        case "test_prep_05_d":
            let count = scanner.readInt()
            let offices = scanner.readInt()
            let positions = readIntArray(&scanner, count: count)
            return lines([
                labeled("positions", positions),
                labeled("offices", offices)
            ])
        case "test_prep_06_a", "test_prep_06_b", "test_prep_10_c":
            let rowCount = scanner.readInt()
            _ = scanner.readInt()
            let grid = readStringArray(&scanner, count: rowCount)
            return lines([labeled("grid", grid)])
        case "test_prep_06_c", "test_prep_06_d", "test_prep_07_c":
            let rowCount = scanner.readInt()
            let columnCount = scanner.readInt()
            let grid = readIntMatrix(&scanner, rows: rowCount, columns: columnCount)
            return lines([labeled("grid", grid)])
        case "test_prep_07_a":
            let count = scanner.readInt()
            let costs = readIntArray(&scanner, count: count)
            return lines([labeled("costs", costs)])
        case "test_prep_07_b":
            let count = scanner.readInt()
            let values = readIntArray(&scanner, count: count)
            return lines([labeled("values", values)])
        case "test_prep_07_d":
            let first = scanner.readString()
            let second = scanner.readString()
            return lines([
                labeled("first", first),
                labeled("second", second)
            ])
        case "test_prep_08_a", "test_prep_08_d":
            let text = scanner.readString()
            return lines([labeled("text", text)])
        case "test_prep_08_b":
            let path = scanner.readString()
            return lines([labeled("path", path)])
        case "test_prep_08_c":
            let count = scanner.readInt()
            let tokens = readStringArray(&scanner, count: count)
            return lines([labeled("tokens", tokens)])
        case "test_prep_09_a":
            let count = scanner.readInt()
            let parts = scanner.readInt()
            let values = readIntArray(&scanner, count: count)
            return lines([
                labeled("values", values),
                labeled("parts", parts)
            ])
        case "test_prep_09_b", "test_prep_10_d":
            let count = scanner.readInt()
            let days = scanner.readInt()
            let weights = readIntArray(&scanner, count: count)
            return lines([
                labeled("weights", weights),
                labeled("days", days)
            ])
        case "test_prep_09_c":
            let count = scanner.readInt()
            let hours = scanner.readInt64()
            let piles = readIntArray(&scanner, count: count)
            return lines([
                labeled("piles", piles),
                labeled("hours", hours)
            ])
        case "test_prep_09_d":
            let count = scanner.readInt()
            let limit = scanner.readInt()
            let weights = readIntArray(&scanner, count: count)
            return lines([
                labeled("weights", weights),
                labeled("limit", limit)
            ])
        default:
            return fallback
        }
    }

    private static func lines(_ values: [String]) -> String {
        values.joined(separator: "\n")
    }

    private static func labeled<T>(_ name: String, _ value: T) -> String {
        "\(name): \(String(reflecting: value))"
    }

    private static func readIntArray(_ scanner: inout TokenScanner, count: Int) -> [Int] {
        (0..<count).map { _ in scanner.readInt() }
    }

    private static func readStringArray(_ scanner: inout TokenScanner, count: Int) -> [String] {
        (0..<count).map { _ in scanner.readString() }
    }

    private static func readPairs(_ scanner: inout TokenScanner, count: Int) -> [(Int, Int)] {
        (0..<count).map { _ in
            (scanner.readInt(), scanner.readInt())
        }
    }

    private static func readIntMatrix(_ scanner: inout TokenScanner, rows: Int, columns: Int) -> [[Int]] {
        (0..<rows).map { _ in
            readIntArray(&scanner, count: columns)
        }
    }
}
