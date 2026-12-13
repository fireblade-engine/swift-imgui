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

#if os(Windows)
/// Keeps Fireblade's cimgui helpers (`Sources/CImGui/cimgui_helpers.cpp`) in `ImGui.dll`. A Windows DLL links a static
/// library member only when something in the DLL references it, and only linked members export their functions; the
/// engine calls these helpers but the ImGui module itself does not.
nonisolated(unsafe) public let _cimguiHelperExports: [Any] = [
    ImFontAtlas_GetTexDataAsRGBA32,
    ImFontAtlas_SetTexID,
    ImGui_LabelTextUnformatted,
    ImGuiTextBuffer_appendf0
]
#endif
