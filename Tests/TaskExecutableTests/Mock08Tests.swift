import XCTest

final class TestPrep08ATests: TaskExecutableTestCase {
    private let target = "test_prep_08_a"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSimplePair() { assertTaskCase(target, 1) }
    func testMismatch() { assertTaskCase(target, 2) }
    func testWrongOrder() { assertTaskCase(target, 3) }
    func testNestedValidStructure() { assertTaskCase(target, 4) }
}

final class TestPrep08BTests: TaskExecutableTestCase {
    private let target = "test_prep_08_b"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testRootPath() { assertTaskCase(target, 1) }
    func testMultipleSlashes() { assertTaskCase(target, 2) }
    func testCannotGoAboveRoot() { assertTaskCase(target, 3) }
    func testComplexPath() { assertTaskCase(target, 4) }
}

final class TestPrep08CTests: TaskExecutableTestCase {
    private let target = "test_prep_08_c"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSingleNumber() { assertTaskCase(target, 1) }
    func testNegativeResult() { assertTaskCase(target, 2) }
    func testDivisionTruncatesTowardZero() { assertTaskCase(target, 3) }
    func testComplexExpression() { assertTaskCase(target, 4) }
}

final class TestPrep08DTests: TaskExecutableTestCase {
    private let target = "test_prep_08_d"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSimpleRepeat() { assertTaskCase(target, 1) }
    func testNestedRepeat() { assertTaskCase(target, 2) }
    func testMultiDigitCount() { assertTaskCase(target, 3) }
    func testMixedPlainText() { assertTaskCase(target, 4) }
}
