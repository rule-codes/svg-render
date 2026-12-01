// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "svg-render",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "SVG Rendering", targets: ["SVG Rendering"]),
        .library(name: "SVG Rendering Test Support", targets: ["SVG Rendering Test Support"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/renderer", branch: "main"),
        .package(url: "https://github.com/rule-codes/renderer-document", branch: "main"),
        .package(url: "https://github.com/rule-codes/svg-standard", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3987", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/formatter",
            branch: "main",
            traits: ["Number", "Conversions", "Tagged"]
        ),
        .package(
            url: "https://github.com/rule-codes/space",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ascii",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/dictionary",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/dictionary-ordered",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ownership-shared",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/hash-table",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/buffer-linear",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/buffer", branch: "main"),
        .package(url: "https://github.com/rule-codes/buffer-ring", branch: "main"),
        .package(url: "https://github.com/rule-codes/geometry", branch: "main", traits: ["Affine"]),
        .package(url: "https://github.com/rule-codes/memory", branch: "main"),
        .package(url: "https://github.com/rule-codes/memory-allocation", branch: "main"),
        .package(url: "https://github.com/rule-codes/storage", branch: "main", traits: ["Generational", "Memory"]),
        .package(url: "https://github.com/rule-codes/store", branch: "main"),
    ],
    targets: [
        .target(
            name: "SVG Rendering",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Renderer", package: "renderer"),
                .product(name: "Renderer Document", package: "renderer-document"),
                .product(name: "SVG Standard", package: "svg-standard"),
                .product(name: "RFC 3987", package: "ietf-rfc-3987"),
                .product(name: "ASCII", package: "ascii"),
                .product(name: "Formatter", package: "formatter"),
                .product(name: "Space", package: "space"),
                .product(name: "Dictionary", package: "dictionary"),
                .product(
                    name: "Dictionary Ordered",
                    package: "dictionary-ordered"
                ),
                .product(name: "Ownership Shared Primitive", package: "ownership-shared"),
                .product(name: "Hash Indexed Primitive", package: "hash-table"),
                .product(name: "Hash Table Primitive", package: "hash-table"),
                .product(name: "Buffer Linear Primitive", package: "buffer-linear"),
                .product(name: "Buffer", package: "buffer"),
                .product(name: "Buffer Linear Bounded Primitive", package: "buffer-linear"),
                .product(name: "Buffer Ring Primitive", package: "buffer-ring"),
                .product(name: "Memory Allocator Pool", package: "memory-allocation"),
                .product(name: "Memory Pool", package: "memory-allocation"),
                .product(name: "Memory Allocator", package: "memory-allocation"),
                .product(name: "Memory", package: "memory"),
                .product(name: "Storage", package: "storage"),
                .product(name: "Store", package: "store"),
                .product(name: "Geometry", package: "geometry"),
            ]
        ),
        .target(
            name: "SVG Rendering Test Support",
            dependencies: [
                .target(name: "SVG Rendering"),
                .product(
                    name: "Space Test Support",
                    package: "space"
                ),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "SVG Rendering Tests",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .target(name: "SVG Rendering"),
                .target(name: "SVG Rendering Test Support"),
            ],
            path: "Tests/SVG Rendering Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    let ecosystem: [SwiftSetting] = [
        .strictMemorySafety(),
        .enableUpcomingFeature("ExistentialAny"),
        .enableUpcomingFeature("InternalImportsByDefault"),
        .enableUpcomingFeature("MemberImportVisibility"),
        .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
        .enableExperimentalFeature("Lifetimes"),
        .enableUpcomingFeature("InferIsolatedConformances"),
    ]

    let package: [SwiftSetting] = []

    target.swiftSettings = (target.swiftSettings ?? []) + ecosystem + package
}
