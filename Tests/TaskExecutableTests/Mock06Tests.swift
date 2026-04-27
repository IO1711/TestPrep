import XCTest

final class TestPrep06ATests: TaskExecutableTestCase {
    private let target = "test_prep_06_a"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testAllWater() { assertTaskCase(target, 1) }
    func testAllLand() { assertTaskCase(target, 2) }
    func testDiagonalCellsAreSeparate() { assertTaskCase(target, 3) }
    func testSingleLandCell() { assertTaskCase(target, 4) }
}

final class TestPrep06BTests: TaskExecutableTestCase {
    private let target = "test_prep_06_b"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSingleOpenCell() { assertTaskCase(target, 1) }
    func testBlockedStart() { assertTaskCase(target, 2) }
    func testUnreachableDestination() { assertTaskCase(target, 3) }
    func testSimpleMaze() { assertTaskCase(target, 4) }
}

final class TestPrep06CTests: TaskExecutableTestCase {
    private let target = "test_prep_06_c"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testNoFreshOranges() { assertTaskCase(target, 1) }
    func testImpossibleSpread() { assertTaskCase(target, 2) }
    func testSingleRottenOrange() { assertTaskCase(target, 3) }
    func testAllRotInOneWave() { assertTaskCase(target, 4) }
}

final class TestPrep06DTests: TaskExecutableTestCase {
    private let target = "test_prep_06_d"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testAllZeroes() { assertTaskCase(target, 1) }
    func testSingleCornerZero() { assertTaskCase(target, 2) }
    func testSingleRow() { assertTaskCase(target, 3) }
    func testCenteredZero() { assertTaskCase(target, 4) }
}
