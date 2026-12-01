// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "cyclic",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Cyclic", targets: ["Cyclic"]),

        .library(name: "Cyclic Foundation Integration", targets: ["Cyclic Foundation Integration"]),
        .library(name: "Cyclic Test Support", targets: ["Cyclic Test Support"]),
    ],
    traits: [
        .trait(name: "Index", description: "Index integration", enabledTraits: ["Tagged"]),
        .trait(name: "Tagged", description: "Tagged integration"),
        .trait(name: "Iterator", description: "Iterator integration"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/index", branch: "main"),
        .package(url: "https://github.com/rule-codes/difference", branch: "main"),
        .package(url: "https://github.com/rule-codes/sequence", branch: "main"),
        .package(url: "https://github.com/rule-codes/iterator", branch: "main"),
        .package(url: "https://github.com/rule-codes/tagged", branch: "main"),

        .package(
            url: "https://github.com/rule-codes/ordinal",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/cardinal",
            branch: "main"
        ),
    ],
    targets: [
        .testTarget(
            name: "Absorbed swift-cyclic-index Tests",
            dependencies: [
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Difference", package: "difference"),
                .product(name: "Index", package: "index"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Tagged", package: "tagged"),
                .target(name: "Cyclic", condition: .when(traits: ["Index"])),
            ],
            path: "Tests/Absorbed swift-cyclic-index Tests",
            resources: [.copy("Fixtures")]
        ),
        .target(
            name: "Cyclic",
            dependencies: [
                .product(name: "Difference", package: "difference"),
                .product(name: "Index", package: "index"),
                .product(name: "Sequence", package: "sequence"),
                .product(name: "Iterator", package: "iterator"),
                .product(name: "Tagged", package: "tagged"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Ordinal", package: "ordinal"),
            ],
            path: "Sources/Cyclic"
        ),

        .target(
            name: "Cyclic Foundation Integration",
            dependencies: [
                .target(name: "Cyclic")
            ],
            path: "Sources/Cyclic Foundation Integration"
        ),
        .target(
            name: "Cyclic Test Support",
            dependencies: [
                .target(name: "Cyclic"),
                .product(name: "Ordinal", package: "ordinal"),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Cyclic Tests",
            dependencies: [
                .target(name: "Cyclic"),
                .target(name: "Cyclic Test Support"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Ordinal", package: "ordinal"),
            ],
            path: "Tests/Cyclic Tests"
        ),
        .testTarget(
            name: "Cyclic Tagged Tests",
            dependencies: [
                .target(name: "Cyclic"),
                .target(name: "Cyclic Test Support"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Tests/Cyclic Tagged Tests"
        ),
        .testTarget(
            name: "Cyclic Iterator Tests",
            dependencies: [
                .target(name: "Cyclic"),
                .target(name: "Cyclic Test Support"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Iterator", package: "iterator"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Sequence", package: "sequence"),
            ],
            path: "Tests/Cyclic Iterator Tests"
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
