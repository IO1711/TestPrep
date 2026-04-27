import XCTest

final class TestPrep10ATests: TaskExecutableTestCase {
    private let target = "test_prep_10_a"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSingleValue() { assertTaskCase(target, 1) }
    func testAllSameValues() { assertTaskCase(target, 2) }
    func testAllDistinctValues() { assertTaskCase(target, 3) }
    func testMixedDuplicates() { assertTaskCase(target, 4) }
}

final class TestPrep10BTests: TaskExecutableTestCase {
    private let target = "test_prep_10_b"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testZeroTarget() { assertTaskCase(target, 1) }
    func testNegativeValues() { assertTaskCase(target, 2) }
    func testSingleMatchingElement() { assertTaskCase(target, 3) }
    func testNoMatchingSubarray() { assertTaskCase(target, 4) }
}

final class TestPrep10CTests: TaskExecutableTestCase {
    private let target = "test_prep_10_c"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSingleOpenCell() { assertTaskCase(target, 1) }
    func testBlockedDestination() { assertTaskCase(target, 2) }
    func testReachableGrid() { assertTaskCase(target, 3) }
    func testCorridorPath() { assertTaskCase(target, 4) }
}

final class TestPrep10DTests: TaskExecutableTestCase {
    private let target = "test_prep_10_d"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testOneDayOnly() { assertTaskCase(target, 1) }
    func testOnePackagePerDay() { assertTaskCase(target, 2) }
    func testSinglePackage() { assertTaskCase(target, 3) }
    func testEqualWeights() { assertTaskCase(target, 4) }
}
