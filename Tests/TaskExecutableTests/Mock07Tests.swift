import XCTest

final class TestPrep07ATests: TaskExecutableTestCase {
    private let target = "test_prep_07_a"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testTwoStairsOnly() { assertTaskCase(target, 1) }
    func testClassicLongerCase() { assertTaskCase(target, 2) }
    func testZeroCosts() { assertTaskCase(target, 3) }
    func testSkipExpensiveSteps() { assertTaskCase(target, 4) }
}

final class TestPrep07BTests: TaskExecutableTestCase {
    private let target = "test_prep_07_b"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSingleHouse() { assertTaskCase(target, 1) }
    func testTwoHouses() { assertTaskCase(target, 2) }
    func testAllZeroes() { assertTaskCase(target, 3) }
    func testMixedBestChoices() { assertTaskCase(target, 4) }
}

final class TestPrep07CTests: TaskExecutableTestCase {
    private let target = "test_prep_07_c"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSingleCell() { assertTaskCase(target, 1) }
    func testSingleRow() { assertTaskCase(target, 2) }
    func testSingleColumn() { assertTaskCase(target, 3) }
    func testCheaperTurningPath() { assertTaskCase(target, 4) }
}

final class TestPrep07DTests: TaskExecutableTestCase {
    private let target = "test_prep_07_d"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testIdenticalStrings() { assertTaskCase(target, 1) }
    func testNoCommonSubsequence() { assertTaskCase(target, 2) }
    func testNonContiguousSubsequence() { assertTaskCase(target, 3) }
    func testRepeatedCharacters() { assertTaskCase(target, 4) }
}
