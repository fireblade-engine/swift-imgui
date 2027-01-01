@_exported import CImGui

extension ImVector_ImDrawListPtr {
    public subscript(index: Int) -> UnsafeMutablePointer<ImDrawList>? {
        guard index >= 0 && index < Int(Size), let Data else { return nil }
        return Data[index]
    }
}

extension ImDrawCmd {
    public var TextureId: ImTextureID? {
        var copy = self
        return ImDrawCmd_GetTexID(&copy)
    }
}

/// Keeps Fireblade's cimgui helpers (`csrc/cimgui_helpers.cpp`) in the dynamic ImGui library. The linker takes a static
/// library member only when something in the ImGui module references it; the engine calls these helpers, but the module
/// itself does not.
nonisolated(unsafe) public let _cimguiHelperExports: [Any] = [
    ImFontAtlas_GetTexDataAsRGBA32,
    ImFontAtlas_SetTexID,
    ImGui_LabelTextUnformatted,
    ImGuiTextBuffer_appendf0
]
