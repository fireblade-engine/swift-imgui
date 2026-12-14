// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "ImGuiGenerator",
    platforms: [
        .macOS(.v14)
    ],
    targets: [
        .executableTarget(
            name: "ImGuiGenerator",
            path: "Sources"
        ),
        .testTarget(
            name: "ImGuiGeneratorTests",
            dependencies: ["ImGuiGenerator"],
            path: "Tests"
        )
    ]
)
