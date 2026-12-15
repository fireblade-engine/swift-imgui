# swift-imgui

[![license](https://img.shields.io/badge/license-MIT-brightgreen.svg)](LICENSE)
[![release](https://img.shields.io/github/v/release/fireblade-engine/swift-imgui)](https://github.com/fireblade-engine/swift-imgui/releases/latest)
[![build](https://github.com/fireblade-engine/swift-imgui/actions/workflows/dependency.yml/badge.svg?branch=main)](https://github.com/fireblade-engine/swift-imgui/actions/workflows/dependency.yml)

[cimgui](https://github.com/cimgui/cimgui), the C binding of [Dear ImGui](https://github.com/ocornut/imgui) (the immediate-mode GUI library in C++, docking branch), as a Swift package with prebuilt static libraries. Developed and maintained as part of the [Fireblade Game Engine project](https://github.com/fireblade-engine).

---

## Installation

swift-imgui requires Swift 6.2 or later and Swift Package Manager (SPM). It supports macOS, iOS, tvOS, and visionOS (arm64), Linux (x86_64), and Windows (x86_64).

Add it to your `Package.swift`:

```swift
// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "MyGame",
    platforms: [.macOS(.v15)],
    dependencies: [
        .package(url: "https://github.com/fireblade-engine/swift-imgui.git", from: "1.92.0")
    ],
    targets: [
        .executableTarget(
            name: "MyGame",
            dependencies: [.product(name: "ImGui", package: "swift-imgui")])
    ]
)
```

The `ImGui` product is a dynamic library, so that an editor and [swift-imguizmo](https://github.com/fireblade-engine/swift-imguizmo) share one ImGui state.

> [!IMPORTANT]
> Depend on a release, not on `main`: the prebuilt libraries are attached to releases only.

---

## Quickstart

The `ImGui` module exposes both the C API of cimgui (unchanged) and a Swift API (`ImGui.createContext()`, `ImGui.newFrame()`, and so on) generated from it:

```swift
import ImGui

func drawFrame() -> Bool {
    guard let context = ImGui.createContext(), let io = ImGui.getIO() else { return false }
    defer { ImGui.destroyContext(ctx: context) }
    io.pointee.DisplaySize = ImVec2(x: 1024, y: 768)
    io.pointee.DeltaTime = 1.0 / 60.0
    guard let fonts = io.pointee.Fonts else { return false }
    igImFontAtlasBuildMain(fonts)

    ImGui.newFrame()
    ImGui.text("Dear ImGui \(ImGui.getVersion())")
    ImGui.render()
    return ImGui.getDrawData()?.pointee.Valid ?? false
}
```

The full API is documented in the [Dear ImGui repository](https://github.com/ocornut/imgui) and the [cimgui repository](https://github.com/cimgui/cimgui).

---

## Versioning

Versions follow upstream: MAJOR.MINOR is the Dear ImGui version, and PATCH is the upstream patch × 100 plus the revision of this package. Each release names the exact cimgui tag.

---

## Contributing

This project is maintained by [Christian Treffs](https://github.com/ctreffs). Report problems with the C binding [upstream in cimgui](https://github.com/cimgui/cimgui/issues), problems with Dear ImGui itself [there](https://github.com/ocornut/imgui/issues), and problems with this package [here](https://github.com/fireblade-engine/swift-imgui/issues).

How to build, test, update, and release it: [dependency repo guide](https://github.com/fireblade-engine/shared-actions/blob/main/docs/dependency-repos.md).

The Swift API in `Sources/ImGui/Generated` is generated from cimgui's definitions by `Tools/ImGuiGenerator` and committed for the pinned cimgui version. After changing the pin, run `bash Scripts/generate-swift-api.sh` and commit the result; the Apple build fails while the committed API differs from a fresh generation (`--check`).

---

## License

The code in this repository is licensed under the MIT License. See [LICENSE](LICENSE) for details.

The packaged libraries keep their own licenses, which your product must also follow:

- Dear ImGui, MIT License, [LICENSES/DearImGui.txt](LICENSES/DearImGui.txt)
- cimgui, MIT License, [LICENSES/cimgui.txt](LICENSES/cimgui.txt)
