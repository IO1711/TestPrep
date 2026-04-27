import XCTest
import TaskSupport

class TaskExecutableTestCase: XCTestCase {
    func assertTaskCase(_ target: String, _ caseIndex: Int, file: StaticString = #filePath, line: UInt = #line) {
        do {
            let result = try TaskChecker.evaluateCase(target: target, index: caseIndex)
            XCTAssertTrue(result.passed, result.failureDescription(), file: file, line: line)
        } catch {
            XCTFail(error.localizedDescription, file: file, line: line)
        }
    }
}
