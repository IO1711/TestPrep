public enum TaskCaseCatalog {
    public static func cases(for target: String) throws -> [TaskCase] {
        switch target {
        case "test_prep_01_a", "test_prep_01_b", "test_prep_01_c", "test_prep_01_d":
            return mock01Cases(for: target)
        case "test_prep_02_a", "test_prep_02_b", "test_prep_02_c", "test_prep_02_d":
            return mock02Cases(for: target)
        case "test_prep_03_a", "test_prep_03_b", "test_prep_03_c", "test_prep_03_d":
            return mock03Cases(for: target)
        case "test_prep_04_a", "test_prep_04_b", "test_prep_04_c", "test_prep_04_d":
            return mock04Cases(for: target)
        case "test_prep_05_a", "test_prep_05_b", "test_prep_05_c", "test_prep_05_d":
            return mock05Cases(for: target)
        case "test_prep_06_a", "test_prep_06_b", "test_prep_06_c", "test_prep_06_d":
            return mock06Cases(for: target)
        case "test_prep_07_a", "test_prep_07_b", "test_prep_07_c", "test_prep_07_d":
            return mock07Cases(for: target)
        case "test_prep_08_a", "test_prep_08_b", "test_prep_08_c", "test_prep_08_d":
            return mock08Cases(for: target)
        case "test_prep_09_a", "test_prep_09_b", "test_prep_09_c", "test_prep_09_d":
            return mock09Cases(for: target)
        case "test_prep_10_a", "test_prep_10_b", "test_prep_10_c", "test_prep_10_d":
            return mock10Cases(for: target)
        default:
            throw TaskCheckerError.missingCases(target: target)
        }
    }
}
