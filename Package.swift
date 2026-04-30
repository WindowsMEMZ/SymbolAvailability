// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SymbolAvailability",
    platforms: [
        .iOS(.v13),
        .macCatalyst(.v13),
        .macOS(.v10_15),
        .tvOS(.v13),
        .visionOS(.v1),
        .watchOS(.v6)
    ],
    products: [
        .library(
            name: "SymbolAvailability",
            targets: ["SymbolAvailability"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/swift-library/swift-gyb", from: "0.0.2")
    ],
    targets: [
        .target(
            name: "SymbolAvailability",
            plugins: [
                .plugin(name: "GybPlugin", package: "swift-gyb")
            ]
        )
    ]
)
