// swift-tools-version: 6.2

import PackageDescription

func twoDigits(_ value: Int) -> String {
    value < 10 ? "0\(value)" : "\(value)"
}

let mockTargets: [(folder: String, target: String)] = (1...10).flatMap { index in
    let folder = "test_prep_\(twoDigits(index))"
    return ["a", "b", "c", "d"].map { letter in
        (folder: folder, target: "\(folder)_\(letter)")
    }
}

let package = Package(
    name: "YandexSummerSchoolPrep",
    products: [
        .library(name: "ContestSupport", targets: ["ContestSupport"])
    ],
    targets: [
        .target(
            name: "ContestSupport",
            path: "Support/ContestSupport"
        ),
        .target(
            name: "TaskSupport",
            dependencies: mockTargets.map { .byName(name: $0.target) },
            path: "Support/TaskSupport"
        ),
        .executableTarget(
            name: "task_check",
            dependencies: ["TaskSupport"],
            path: "Support/task_check"
        ),
        .testTarget(
            name: "TaskExecutableTests",
            dependencies: ["TaskSupport"],
            path: "Tests/TaskExecutableTests"
        )
    ] + mockTargets.map { mock in
        .target(
            name: mock.target,
            path: "\(mock.folder)/Sources/\(mock.target)"
        )
    }
)
