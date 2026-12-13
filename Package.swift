// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CImGui_Apple", url: "https://github.com/fireblade-engine/swift-imgui/releases/download/1.92.900/CImGui_Apple.artifactbundle.zip", checksum: "9d3f3e01d6aabc8431b74ac82d4640c8e0eca3fad2c8e725a47e9bb9d2521f24"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CImGui_Linux", url: "https://github.com/fireblade-engine/swift-imgui/releases/download/1.92.900/CImGui_Linux.artifactbundle.zip", checksum: "ac54168ea7023c2fd4db3fa99bc3417f4b7c5a11f85c0dc84d42d169219f3caf"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CImGui_Windows", url: "https://github.com/fireblade-engine/swift-imgui/releases/download/1.92.900/CImGui_Windows.artifactbundle.zip", checksum: "dded5b7d89a7d786cb353e3e80ba36428d38e5521a98bbca6450fcdac14792e7"),
]
#else
let binaries: [Target] = []
#endif
// END BINARIES

// Dear ImGui is C++; the Swift product is dynamic so the editor and ImGuizmo share one ImGui state.
let cxxRuntime: [LinkerSetting] = [
    .linkedLibrary("c++", .when(platforms: [.macOS, .iOS, .tvOS, .visionOS])),
    .linkedLibrary("stdc++", .when(platforms: [.linux]))
]

let package = Package(
    name: "swift-imgui",
    platforms: [.macOS(.v15), .iOS(.v18), .tvOS(.v26), .visionOS(.v26)],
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
