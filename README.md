# swift-imgui

[ImGui](https://github.com/cimgui/cimgui) as a Swift package with prebuilt static libraries, for the [Fireblade](https://github.com/fireblade-engine) engine.

```swift
.package(url: "https://github.com/fireblade-engine/swift-imgui.git", exact: "<version>")
```

Depend on a release: `main` cannot be built as a package, because its prebuilt archives are attached to releases only. Versions follow upstream (MAJOR.MINOR from upstream, PATCH = upstream patch × 100 + revision); each release names the exact upstream tag.

Built to the fireblade-engine dependency repo blueprint; how to update, release and build it locally: [shared-actions/docs/dependency-repos.md](https://github.com/fireblade-engine/shared-actions/blob/main/docs/dependency-repos.md).

`Sources/ImGui/Generated` is the Swift API generated from cimgui's definitions by `Tools/ImGuiGenerator`, committed for the pinned cimgui version. After changing the pin, run `bash Scripts/generate-swift-api.sh` and commit the result; the Apple build fails while the committed API differs from a fresh generation (`--check`).
