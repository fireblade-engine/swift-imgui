// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CImGui_Apple", url: "https://github.com/fireblade-engine/swift-imgui/releases/download/1.92.902/CImGui_Apple.artifactbundle.zip", checksum: "903d55b2edae9fce786e5f3fd2925d744698e9cd284d1ac1397b9e51baf7efd7"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CImGui_Linux", url: "https://github.com/fireblade-engine/swift-imgui/releases/download/1.92.902/CImGui_Linux.artifactbundle.zip", checksum: "3ab6a294852877fedff0c1d117a9ae081701ea03ef6ca4c57323e13406684673"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CImGui_Windows", url: "https://github.com/fireblade-engine/swift-imgui/releases/download/1.92.902/CImGui_Windows.artifactbundle.zip", checksum: "73583ff247e261505ff125240472dbfd802fb23b0f15d33c0c7c5ae8facd89cf"),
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
