import Foundation

public final class FastScanner {
    private var data: [UInt8] = Array(FileHandle.standardInput.readDataToEndOfFile()) + [0]
    private var index: Int = 0

    public init() {}

    public func readInt() -> Int {
        skipSpaces()
        var sign = 1
        if data[index] == 45 {
            sign = -1
            index += 1
        }
        var number = 0
        while data[index] >= 48 && data[index] <= 57 {
            number = number * 10 + Int(data[index] - 48)
            index += 1
        }
        return number * sign
    }

    public func readInt64() -> Int64 {
        Int64(readString()) ?? 0
    }

    public func readString() -> String {
        skipSpaces()
        let start = index
        while data[index] > 32 {
            index += 1
        }
        return String(decoding: data[start..<index], as: UTF8.self)
    }

    public func readIntArray(_ count: Int) -> [Int] {
        var result: [Int] = []
        result.reserveCapacity(count)
        for _ in 0..<count {
            result.append(readInt())
        }
        return result
    }

    private func skipSpaces() {
        while data[index] <= 32 {
            index += 1
        }
    }
}

public func printIntArray(_ values: [Int]) {
    print(values.map(String.init).joined(separator: " "))
}
