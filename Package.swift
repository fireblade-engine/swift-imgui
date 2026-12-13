// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
let binaries: [Target] = []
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
