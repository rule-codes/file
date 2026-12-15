// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "file",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "File",
            targets: ["File"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/rule-codes/path",
            branch: "main"
        )
    ],
    targets: [
        .target(
            name: "File",
            dependencies: [
                .product(name: "Path", package: "path")
            ]
        ),
        .testTarget(
            name: "File Tests",
            dependencies: [
                .target(name: "File"),
                .product(name: "Path", package: "path"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
