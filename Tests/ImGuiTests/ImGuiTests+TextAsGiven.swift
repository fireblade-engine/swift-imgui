import Foundation
import ImGui
import Testing

/// A text reaches the screen exactly as it was given, also when it has a "%" in it: a path as a URL has "%20".
extension ImGuiTests {

    /// The functions that show a text. Two are missing: `setItemTooltip` needs a mouse that rests on an item and then does what `setTooltip`
    /// does, and `debugLog` writes only into the context, which Swift cannot read: the headers leave
    /// out members that the built library has, so everything after `IO` is in another place.
    enum TextFunction: CaseIterable {
        case text, textColored, textDisabled, textWrapped, textAligned, labelText, bulletText, setTooltip, logText
        case treeNode, treeNodeOfPointer, treeNodeEx, treeNodeExOfPointer

        func callAsFunction(_ format: String, _ arguments: CVarArg...) {
            // Swift cannot pass on a variable number of arguments, and the tests need none or one.
            guard let argument = arguments.first else {
                show(format)
                return
            }
            show(format, argument)
        }

        private func show(_ text: String) {
            switch self {
            case .text: ImGui.text(text)
            case .textColored: ImGui.textColored(ImVec4(x: 1, y: 0, z: 0, w: 1), text)
            case .textDisabled: ImGui.textDisabled(text)
            case .textWrapped: ImGui.textWrapped(text)
            case .textAligned: ImGui.textAligned(alignX: 0, sizeX: 0, text)
            case .labelText: ImGui.labelText("Label", text)
            case .bulletText: ImGui.bulletText(text)
            case .setTooltip: ImGui.setTooltip(text)
            case .logText: ImGui.logText(text)
            case .treeNode: close(ImGui.treeNode("id", text))
            case .treeNodeOfPointer: close(ImGui.treeNode(Self.pointer, text))
            case .treeNodeEx: close(ImGui.treeNodeEx("id", flags: [], text))
            case .treeNodeExOfPointer: close(ImGui.treeNodeEx(Self.pointer, flags: [], text))
            }
        }

        private func show(_ format: String, _ argument: CVarArg) {
            switch self {
            case .text: ImGui.text(format, argument)
            case .textColored: ImGui.textColored(ImVec4(x: 1, y: 0, z: 0, w: 1), format, argument)
            case .textDisabled: ImGui.textDisabled(format, argument)
            case .textWrapped: ImGui.textWrapped(format, argument)
            case .textAligned: ImGui.textAligned(alignX: 0, sizeX: 0, format, argument)
            case .labelText: ImGui.labelText("Label", format, argument)
            case .bulletText: ImGui.bulletText(format, argument)
            case .setTooltip: ImGui.setTooltip(format, argument)
            case .logText: ImGui.logText(format, argument)
            case .treeNode: close(ImGui.treeNode("id", format, argument))
            case .treeNodeOfPointer: close(ImGui.treeNode(Self.pointer, format, argument))
            case .treeNodeEx: close(ImGui.treeNodeEx("id", flags: [], format, argument))
            case .treeNodeExOfPointer: close(ImGui.treeNodeEx(Self.pointer, flags: [], format, argument))
            }
        }

        private static var pointer: UnsafeMutableRawPointer? { UnsafeMutableRawPointer(bitPattern: 1) }

        private func close(_ isOpen: Bool) {
            if isOpen {
                ImGui.treePop()
            }
        }
    }

    /// Every one of them can be read as a format: "%n" ends the process on macOS, and "%s" reads memory that is not there.
    private static let texts = ["My%20new%20game", "50%d of %@ and %s", "100%", "50%% off", "%"]

    /// What ImGui logs of one frame.
    private func shown(_ draw: () -> Void) throws -> String {
        let context = try #require(ImGui.createContext())
        defer { ImGui.destroyContext(ctx: context) }
        let io = try #require(ImGui.getIO())
        io.pointee.IniFilename = nil
        io.pointee.DisplaySize = ImVec2(x: 1024, y: 768)
        io.pointee.DeltaTime = 1.0 / 60.0
        igImFontAtlasBuildMain(io.pointee.Fonts)
        let log = FileManager.default.temporaryDirectory.appending(component: "\(UUID()).txt")
        // As the C library takes it, on Windows without the slash before the drive.
        let path = log.withUnsafeFileSystemRepresentation { $0.map { String(cString: $0) } }
        defer { #expect(throws: Never.self) { try FileManager.default.removeItem(at: log) } }

        ImGui.newFrame()
        var open = true
        ImGui.begin(name: "Texts", open: &open)
        ImGui.logToFile(autoOpenDepth: -1, filename: path)
        draw()
        ImGui.logFinish()
        ImGui.end()
        ImGui.render()
        return try String(contentsOf: log, encoding: .utf8)
    }

    @Test(arguments: TextFunction.allCases, texts)
    func everyFunctionShowsTheText(function: TextFunction, text: String) throws {
        #expect(try shown { function(text) }.contains(text))
        #expect(try shown { function("%@", text) }.contains(text))
    }

    @Test(arguments: TextFunction.allCases)
    func aLongTextIsNotCut(function: TextFunction) throws {
        let text = String(repeating: "0123456789", count: 1_000)

        #expect(try shown { function(text) }.contains(text))
    }

    /// With arguments, the first text is a format, as in C.
    @Test(arguments: TextFunction.allCases)
    func aFormatIsReadOnce(function: TextFunction) throws {
        #expect(try shown { function("50%% of %s", "100%new") }.contains("50% of 100%new"))
    }

    @Test func aTextBufferTakesTheTextAsGiven() throws {
        let buffer = try #require(ImGuiTextBuffer.create())
        defer { ImGuiTextBuffer.destroy(buffer) }

        for text in Self.texts {
            ImGuiTextBuffer.appendf(selfVal: buffer, text)
            ImGuiTextBuffer.appendf(selfVal: buffer, "%@", text)
        }

        #expect(ImGuiTextBuffer.c_str(selfVal: buffer) == Self.texts.map { $0 + $0 }.joined())
    }
}
