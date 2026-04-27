import XCTest

final class TestPrep09ATests: TaskExecutableTestCase {
    private let target = "test_prep_09_a"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSinglePartition() { assertTaskCase(target, 1) }
    func testOneElementPerPartition() { assertTaskCase(target, 2) }
    func testSingleElementArray() { assertTaskCase(target, 3) }
    func testUnevenPartitioning() { assertTaskCase(target, 4) }
}

final class TestPrep09BTests: TaskExecutableTestCase {
    private let target = "test_prep_09_b"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testOneDayOnly() { assertTaskCase(target, 1) }
    func testOnePackagePerDay() { assertTaskCase(target, 2) }
    func testSinglePackage() { assertTaskCase(target, 3) }
    func testTrickyDistribution() { assertTaskCase(target, 4) }
}

final class TestPrep09CTests: TaskExecutableTestCase {
    private let target = "test_prep_09_c"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSinglePile() { assertTaskCase(target, 1) }
    func testSpeedOneIsEnough() { assertTaskCase(target, 2) }
    func testNeedMaximumPileSpeed() { assertTaskCase(target, 3) }
    func testMixedPiles() { assertTaskCase(target, 4) }
}

final class TestPrep09DTests: TaskExecutableTestCase {
    private let target = "test_prep_09_d"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSinglePerson() { assertTaskCase(target, 1) }
    func testAllCanBePaired() { assertTaskCase(target, 2) }
    func testNoOneCanPair() { assertTaskCase(target, 3) }
    func testDuplicateWeights() { assertTaskCase(target, 4) }
}
