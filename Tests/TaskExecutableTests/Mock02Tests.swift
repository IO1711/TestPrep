import XCTest

final class TestPrep02ATests: TaskExecutableTestCase {
    private let target = "test_prep_02_a"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testZeroChangesAllowed() { assertTaskCase(target, 1) }
    func testAlreadyUniform() { assertTaskCase(target, 2) }
    func testCanReplaceWholeString() { assertTaskCase(target, 3) }
    func testAlternatingCharacters() { assertTaskCase(target, 4) }
}

final class TestPrep02BTests: TaskExecutableTestCase {
    private let target = "test_prep_02_b"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testExactSingleCharacterCover() { assertTaskCase(target, 1) }
    func testNoPossibleCover() { assertTaskCase(target, 2) }
    func testRepeatedRequirement() { assertTaskCase(target, 3) }
    func testLeftmostMinimumWindow() { assertTaskCase(target, 4) }
}

final class TestPrep02CTests: TaskExecutableTestCase {
    private let target = "test_prep_02_c"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testTargetLongerThanSource() { assertTaskCase(target, 1) }
    func testExactMatchWindow() { assertTaskCase(target, 2) }
    func testRepeatedCharacters() { assertTaskCase(target, 3) }
    func testNoAnagrams() { assertTaskCase(target, 4) }
}

final class TestPrep02DTests: TaskExecutableTestCase {
    private let target = "test_prep_02_d"
    func testSampleCase() { assertTaskCase(target, 0) }
    func testSingleTopicOnly() { assertTaskCase(target, 1) }
    func testExactlyTwoTopics() { assertTaskCase(target, 2) }
    func testThirdTopicAppearsLate() { assertTaskCase(target, 3) }
    func testMixedSequence() { assertTaskCase(target, 4) }
}
