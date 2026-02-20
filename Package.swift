// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "DropZoneModifier",
    platforms: [.macOS(.v14), .iOS(.v17)],
    products: [
        .library(
            name: "DropZoneModifier",
            targets: ["DropZoneModifier"]
        ),
    ],
    targets: [
        .target(name: "DropZoneModifier"),
        .testTarget(
            name: "DropZoneModifierTests",
            dependencies: ["DropZoneModifier"]
        ),
    ]
)
