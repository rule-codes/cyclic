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
        .library(name: "Cyclic Test Support", targets: ["Cyclic Test Support"]),
    ],
    traits: [
        .trait(name: "Index", description: "Index integration", enabledTraits: ["Tagged"]),
        .trait(name: "Tagged", description: "Tagged integration"),
        .trait(name: "Iterator", description: "Iterator integration"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/compiler", branch: "main"),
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
        .target(
            name: "Cyclic",
            dependencies: [
                .product(name: "Difference", package: "difference", condition: .when(traits: ["Index"])),
                .product(name: "Index", package: "index", condition: .when(traits: ["Index"])),
                .product(name: "Sequence", package: "sequence", condition: .when(traits: ["Iterator"])),
                .product(name: "Iterator", package: "iterator", condition: .when(traits: ["Iterator"])),
                .product(name: "Tagged", package: "tagged"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Ordinal", package: "ordinal"),
            ],
            path: "Sources/Cyclic"
        ),

        .target(
            name: "Cyclic Test Support",
            dependencies: [
                .target(name: "Cyclic")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Cyclic Tests",
            dependencies: [
                .target(name: "Cyclic"),
                .target(name: "Cyclic Test Support"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Difference", package: "difference"),
                .product(name: "Index", package: "index"),
                .product(name: "Iterator", package: "iterator", condition: .when(traits: ["Iterator"])),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Tagged", package: "tagged"),
                .product(name: "Compiler Test Support", package: "compiler", condition: .when(traits: ["Index"])),
            ],
            path: "Tests/Cyclic Tests",
            resources: [.copy("Fixtures")]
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
