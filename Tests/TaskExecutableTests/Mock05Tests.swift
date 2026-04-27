import XCTest

final class TestPrep05ATests: TaskExecutableTestCase {
    private let target = "test_prep_05_a"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSingleInterval() { assertTaskCase(target, 1) }
    func testTouchingClosedIntervalsMerge() { assertTaskCase(target, 2) }
    func testNestedIntervals() { assertTaskCase(target, 3) }
    func testUnsortedInput() { assertTaskCase(target, 4) }
}

final class TestPrep05BTests: TaskExecutableTestCase {
    private let target = "test_prep_05_b"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSingleMeeting() { assertTaskCase(target, 1) }
    func testTouchingMeetingsReuseRoom() { assertTaskCase(target, 2) }
    func testAllOverlap() { assertTaskCase(target, 3) }
    func testMixedOverlap() { assertTaskCase(target, 4) }
}

final class TestPrep05CTests: TaskExecutableTestCase {
    private let target = "test_prep_05_c"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSingleValueArray() { assertTaskCase(target, 1) }
    func testExactMatches() { assertTaskCase(target, 2) }
    func testTieChoosesSmallerValue() { assertTaskCase(target, 3) }
    func testNegativeQueries() { assertTaskCase(target, 4) }
}

final class TestPrep05DTests: TaskExecutableTestCase {
    private let target = "test_prep_05_d"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testTwoOfficesUsesEndpoints() { assertTaskCase(target, 1) }
    func testChooseEveryPosition() { assertTaskCase(target, 2) }
    func testNegativeAndUnsortedPositions() { assertTaskCase(target, 3) }
    func testClusteredPositions() { assertTaskCase(target, 4) }
}
