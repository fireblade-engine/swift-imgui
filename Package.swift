// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CImGui_Apple", url: "https://github.com/fireblade-engine/swift-imgui/releases/download/1.92.904/CImGui_Apple.artifactbundle.zip", checksum: "ab571e67b4afa5cc321b1a89a25fe0ea51e5499c8b41cb68f5fb0664fd9daf62"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CImGui_Linux", url: "https://github.com/fireblade-engine/swift-imgui/releases/download/1.92.904/CImGui_Linux.artifactbundle.zip", checksum: "f6e6b3c44ca62cd8e928de7abc9ff71a220f6a80bddee24487fa07e0731a61dd"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CImGui_Windows", url: "https://github.com/fireblade-engine/swift-imgui/releases/download/1.92.904/CImGui_Windows.artifactbundle.zip", checksum: "92b6e073d773c4c21e943889eccc5ba85abc3f8ccad466ec807cd41d9bd1f34d"),
]
#else
let binaries: [Target] = []
#endif
// END BINARIES

// BEGIN PLATFORMS (written by the shared-actions manifest writer from its platforms.json; empty on main)
let platforms: [SupportedPlatform] = [.macOS("15.0"), .iOS("18.0"), .tvOS("26.0"), .visionOS("26.0")]
// END PLATFORMS

// Dear ImGui is C++; the Swift product is dynamic so the editor and ImGuizmo share one ImGui state.
let cxxRuntime: [LinkerSetting] = [
    .linkedLibrary("c++", .when(platforms: [.macOS, .iOS, .tvOS, .visionOS])),
    .linkedLibrary("stdc++", .when(platforms: [.linux]))
]

let package = Package(
    name: "swift-imgui",
    platforms: platforms.isEmpty ? nil : platforms, // SwiftPM rejects an empty list
    products: [.library(name: "ImGui", type: .dynamic, targets: ["ImGui"])],
    targets: binaries + [
        .target(
            name: "ImGui",
            dependencies: binaries.map { .target(name: $0.name) },
            exclude: ["Generated/skipped_apis.json"],
            linkerSettings: cxxRuntime
        ),
        .testTarget(name: "ImGuiTests", dependencies: ["ImGui"], linkerSettings: cxxRuntime)
    ],
    cxxLanguageStandard: .cxx20
)
