// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "translation",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [.library(name: "Translation", targets: ["Translation"])],
    traits: [
        .trait(name: "Affine", description: "Affine integration")
    ],
    dependencies: [
        .package(
            url: "https://github.com/rule-codes/affine",
            branch: "main",
            traits: [.trait(name: "Tagged", condition: .when(traits: ["Affine"])), .trait(name: "Vector", condition: .when(traits: ["Affine"]))]
        ),
        .package(url: "https://github.com/rule-codes/displacement", branch: "main"),
        .package(url: "https://github.com/rule-codes/vector", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "Translation",
            dependencies: [
                .product(name: "Displacement", package: "displacement"),
                .product(name: "Affine", package: "affine", condition: .when(traits: ["Affine"])),

            ]
        ),
        .testTarget(
            name: "Translation Tests",
            dependencies: [
                .target(name: "Translation"),
                .product(name: "Displacement", package: "displacement"),
                .product(name: "Vector", package: "vector"),
                .product(name: "Affine", package: "affine", condition: .when(traits: ["Affine"])),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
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
