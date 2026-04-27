import XCTest

final class TestPrep04ATests: TaskExecutableTestCase {
    private let target = "test_prep_04_a"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testZeroLimitAllEqual() { assertTaskCase(target, 1) }
    func testSingleElement() { assertTaskCase(target, 2) }
    func testWholeArrayValid() { assertTaskCase(target, 3) }
    func testWindowNeedsShrinking() { assertTaskCase(target, 4) }
}

final class TestPrep04BTests: TaskExecutableTestCase {
    private let target = "test_prep_04_b"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSingleDay() { assertTaskCase(target, 1) }
    func testStrictlyDecreasing() { assertTaskCase(target, 2) }
    func testStrictlyIncreasing() { assertTaskCase(target, 3) }
    func testDuplicateTemperatures() { assertTaskCase(target, 4) }
}

final class TestPrep04CTests: TaskExecutableTestCase {
    private let target = "test_prep_04_c"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSingleBar() { assertTaskCase(target, 1) }
    func testAllEqualBars() { assertTaskCase(target, 2) }
    func testIncreasingHeights() { assertTaskCase(target, 3) }
    func testDecreasingHeights() { assertTaskCase(target, 4) }
}

final class TestPrep04DTests: TaskExecutableTestCase {
    private let target = "test_prep_04_d"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSingleBar() { assertTaskCase(target, 1) }
    func testFlatSurface() { assertTaskCase(target, 2) }
    func testSimpleBowl() { assertTaskCase(target, 3) }
    func testMultipleBowls() { assertTaskCase(target, 4) }
}
