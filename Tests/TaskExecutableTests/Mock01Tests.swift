import XCTest

final class TestPrep01ATests: TaskExecutableTestCase {
    private let target = "test_prep_01_a"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSingleValue() { assertTaskCase(target, 1) }
    func testAllEqualValues() { assertTaskCase(target, 2) }
    func testAllUniqueValues() { assertTaskCase(target, 3) }
    func testWindowJumpCase() { assertTaskCase(target, 4) }
}

final class TestPrep01BTests: TaskExecutableTestCase {
    private let target = "test_prep_01_b"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSingleElementAnswer() { assertTaskCase(target, 1) }
    func testNoValidSubarray() { assertTaskCase(target, 2) }
    func testWholeArrayNeeded() { assertTaskCase(target, 3) }
    func testMiddleElementBest() { assertTaskCase(target, 4) }
}

final class TestPrep01CTests: TaskExecutableTestCase {
    private let target = "test_prep_01_c"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testEmptyIntersection() { assertTaskCase(target, 1) }
    func testMultiplicityIsPreserved() { assertTaskCase(target, 2) }
    func testSingleElementAgainstLongArray() { assertTaskCase(target, 3) }
    func testRepeatedValues() { assertTaskCase(target, 4) }
}

final class TestPrep01DTests: TaskExecutableTestCase {
    private let target = "test_prep_01_d"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testWindowSizeOne() { assertTaskCase(target, 1) }
    func testWindowSizeAll() { assertTaskCase(target, 2) }
    func testNegativeValues() { assertTaskCase(target, 3) }
    func testDuplicateValues() { assertTaskCase(target, 4) }
}
