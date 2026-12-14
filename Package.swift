// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CImGui_Apple", url: "https://github.com/fireblade-engine/swift-imgui/releases/download/1.92.901/CImGui_Apple.artifactbundle.zip", checksum: "83c1eff1c6c9d896d50be7bd2824518c2e9ae770787bddc1beabc8826bc51dd9"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CImGui_Linux", url: "https://github.com/fireblade-engine/swift-imgui/releases/download/1.92.901/CImGui_Linux.artifactbundle.zip", checksum: "f99b0371ad52357c50ba1afe1eae16cd07b5ae53a3a8190a6bac299b576deb76"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CImGui_Windows", url: "https://github.com/fireblade-engine/swift-imgui/releases/download/1.92.901/CImGui_Windows.artifactbundle.zip", checksum: "b5a2396cfe2fa46592b21514adb8dbdd69dcb26fcdb0f784b959cbc1da9a695a"),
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
    platforms: platforms,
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
