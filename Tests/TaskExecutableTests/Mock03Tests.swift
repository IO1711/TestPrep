import XCTest

final class TestPrep03ATests: TaskExecutableTestCase {
    private let target = "test_prep_03_a"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSingleCharacter() { assertTaskCase(target, 1) }
    func testSimpleBalancedString() { assertTaskCase(target, 2) }
    func testAllSameCharacters() { assertTaskCase(target, 3) }
    func testMixedPattern() { assertTaskCase(target, 4) }
}

final class TestPrep03BTests: TaskExecutableTestCase {
    private let target = "test_prep_03_b"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSingleMatchingElement() { assertTaskCase(target, 1) }
    func testAllZeroesTargetZero() { assertTaskCase(target, 2) }
    func testNegativeValues() { assertTaskCase(target, 3) }
    func testNoMatchingSubarray() { assertTaskCase(target, 4) }
}

final class TestPrep03CTests: TaskExecutableTestCase {
    private let target = "test_prep_03_c"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testNoZeroSumSubarray() { assertTaskCase(target, 1) }
    func testSingleZero() { assertTaskCase(target, 2) }
    func testZeroSumInTheMiddle() { assertTaskCase(target, 3) }
    func testRepeatedPrefixSums() { assertTaskCase(target, 4) }
}

final class TestPrep03DTests: TaskExecutableTestCase {
    private let target = "test_prep_03_d"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSingleDivisibleElement() { assertTaskCase(target, 1) }
    func testNegativeNumbers() { assertTaskCase(target, 2) }
    func testAllZeroes() { assertTaskCase(target, 3) }
    func testNoDivisibleSubarray() { assertTaskCase(target, 4) }
}
