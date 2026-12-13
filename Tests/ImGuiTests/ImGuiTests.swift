import ImGui
import Testing

@Suite(.serialized) struct ImGuiTests {

    @Test func contextCreationAndVersionCheck() throws {
        let context = ImGui.createContext()
        let resolvedContext = try #require(context)
        defer { ImGui.destroyContext(ctx: resolvedContext) }

        let versionStr = ImGui.getVersion()

        #expect(!versionStr.isEmpty)
        #expect(versionStr.contains("1.9"))
    }

    @Test func dockingConfiguration() throws {
        let context = ImGui.createContext()
        let resolvedContext = try #require(context)
        defer { ImGui.destroyContext(ctx: resolvedContext) }

        let ioPtr = ImGui.getIO()
        let io = try #require(ioPtr)

        io.pointee.ConfigFlags |= ImGuiConfigFlags.dockingEnable.rawValue
        let isDockingEnabled = (io.pointee.ConfigFlags & ImGuiConfigFlags.dockingEnable.rawValue) != 0
        #expect(isDockingEnabled)
    }

    @Test func newFrameAndRenderCycle() throws {
        let context = ImGui.createContext()
        let resolvedContext = try #require(context)
        defer { ImGui.destroyContext(ctx: resolvedContext) }

        let ioPtr = ImGui.getIO()
        let io = try #require(ioPtr)
        io.pointee.DisplaySize = ImVec2(x: 1024, y: 768)
        io.pointee.DeltaTime = 1.0 / 60.0

        let fonts = try #require(io.pointee.Fonts)
        igImFontAtlasBuildMain(fonts)

        ImGui.newFrame()
        var showDemo = true
        ImGui.showDemoWindow(open: &showDemo)
        ImGui.render()

        let drawDataPtr = ImGui.getDrawData()
        let drawData = try #require(drawDataPtr)
        #expect(drawData.pointee.Valid)
    }

    @Test func variadicAndCallbackAPIs() throws {
        let context = ImGui.createContext()
        let resolvedContext = try #require(context)
        defer { ImGui.destroyContext(ctx: resolvedContext) }

        let ioPtr = ImGui.getIO()
        let io = try #require(ioPtr)
        io.pointee.DisplaySize = ImVec2(x: 1024, y: 768)
        io.pointee.DeltaTime = 1.0 / 60.0

        let fonts = try #require(io.pointee.Fonts)
        igImFontAtlasBuildMain(fonts)

        ImGui.newFrame()

        var open = true
        ImGui.begin(name: "Variadic & Callbacks Window", open: &open, flags: [])

        ImGui.text("Interpolated string: \(42)")
        ImGui.text("Formatted score: %d", 100)
        ImGui.textColored(ImVec4(x: 1, y: 0, z: 0, w: 1), "Health: %.1f%%", 98.5)
        ImGui.textDisabled("Disabled note")
        ImGui.textWrapped("Long wrapped paragraph")
        ImGui.bulletText("Bullet item %d", 1)
        ImGui.labelText("Label", "Value %s", "OK")

        if ImGui.treeNode("node_1", "Node %d", 1) {
            ImGui.treePop()
        }

        var currentComboIndex: Int32 = 0
        let comboChanged = ImGui.combo("Options", currentItem: &currentComboIndex, items: ["One", "Two", "Three"])
        #expect(!comboChanged)

        var currentListIndex: Int32 = 1
        let listChanged = ImGui.listBox("List", currentItem: &currentListIndex, items: ["A", "B", "C"])
        #expect(!listChanged)

        let values: [Float] = [1.0, 2.5, 3.8, 1.2]
        ImGui.plotLines("Values", values: values)
        ImGui.plotHistogram("Histogram", values: values)

        ImGui.end()

        ImGui.render()

        let drawDataPtr = ImGui.getDrawData()
        let drawData = try #require(drawDataPtr)
        #expect(drawData.pointee.Valid)
    }

    @Test func constructorsDestructorsAndDoublePointerAPIs() throws {
        let context = ImGui.createContext()
        let resolvedContext = try #require(context)
        defer { ImGui.destroyContext(ctx: resolvedContext) }

        let filterPtr = ImGuiTextFilter.create("test")
        let filter = try #require(filterPtr)
        defer { ImGuiTextFilter.destroy(filter) }

        let isActive = ImGuiTextFilter.isActive(selfVal: filter)
        #expect(isActive)

        var hoveredWindow: UnsafeMutablePointer<ImGuiWindow>?
        var hoveredUnder: UnsafeMutablePointer<ImGuiWindow>?
        ImGui.findHoveredWindowEx(pos: ImVec2(x: 100, y: 100), findFirstAndInAnyViewport: false, hoveredWindow: &hoveredWindow, hoveredWindowUnderMovingWindow: &hoveredUnder)
    }
}
