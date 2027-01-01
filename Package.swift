// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CImGui_Apple", url: "https://github.com/fireblade-engine/swift-imgui/releases/download/1.92.905/CImGui_Apple.artifactbundle.zip", checksum: "991de475de2e9560f69f9154311738d29081e111f2fb4668b97caeb1999e01fd"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CImGui_Linux", url: "https://github.com/fireblade-engine/swift-imgui/releases/download/1.92.905/CImGui_Linux.artifactbundle.zip", checksum: "db289e474c15e088cd6d0cfce22bd6152d0b041843977e56b84be3d53288dea3"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CImGui_Windows", url: "https://github.com/fireblade-engine/swift-imgui/releases/download/1.92.905/CImGui_Windows.artifactbundle.zip", checksum: "537e7b07977a2293ad2aa8edbf29127de997bb54871782a524dfce349e5be4b4"),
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
