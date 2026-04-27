import Foundation
import TaskSupport

enum TerminalColor {
    static let reset = "\u{001B}[0m"
    static let red = "\u{001B}[31m"
    static let green = "\u{001B}[32m"
    static let yellow = "\u{001B}[33m"
    static let cyan = "\u{001B}[36m"
    static let bold = "\u{001B}[1m"
}

func color(_ text: String, _ code: String) -> String {
    code + text + TerminalColor.reset
}

func printUsage() {
    print("Usage: swift run task_check 01-a")
    print("   or: swift run task_check test_prep_01_a")
}

guard CommandLine.arguments.count == 2 else {
    printUsage()
    exit(1)
}

do {
    let target = try TaskChecker.resolveTarget(CommandLine.arguments[1])
    let results = try TaskChecker.evaluate(target: target)
    let heading = color("Checking \(target)", TerminalColor.bold + TerminalColor.cyan)
    print(heading)
    print(String(repeating: "=", count: max(heading.count - 9, 24)))

    for (index, result) in results.enumerated() {
        let statusText = result.passed ? color("PASS", TerminalColor.green + TerminalColor.bold) : color("FAIL", TerminalColor.red + TerminalColor.bold)
        print("\n[\(index + 1)/\(results.count)] \(statusText) \(result.testCase.name)")
        print(color("Parameters:", TerminalColor.cyan))
        print(result.testCase.displayInput)

        if result.passed {
            let shownReturned = result.actual.isEmpty ? "<empty>" : result.actual
            print(color("Returned:", TerminalColor.cyan))
            print(shownReturned)
            print(color("Why:", TerminalColor.cyan))
            print("Returned answer matched the reference answer.")
        } else {
            let shownExpected = result.expected.isEmpty ? "<empty>" : result.expected
            let shownActual = result.actual.isEmpty ? "<empty>" : result.actual
            print(color("Expected:", TerminalColor.cyan))
            print(shownExpected)
            print(color("Returned:", TerminalColor.cyan))
            print(shownActual)
            print(color("Why:", TerminalColor.cyan))
            print(result.reason)
        }
    }

    let passedCount = results.filter(\.passed).count
    let failedCount = results.count - passedCount
    let summaryColor = failedCount == 0 ? TerminalColor.green + TerminalColor.bold : TerminalColor.red + TerminalColor.bold
    print("\n" + color("Summary", TerminalColor.bold + TerminalColor.cyan))
    print(color("\(passedCount) passed, \(failedCount) failed", summaryColor))

    exit(failedCount == 0 ? 0 : 1)
} catch {
    print(color("ERROR", TerminalColor.red + TerminalColor.bold), error.localizedDescription)
    exit(1)
}
