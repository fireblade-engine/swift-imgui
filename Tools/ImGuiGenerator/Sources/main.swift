import Foundation

func runGenerator() throws {
    guard CommandLine.arguments.count > 2 else {
        print("Usage: ImGuiGenerator <path-to-cimgui-definitions> <output-directory>")
        exit(EXIT_FAILURE)
    }

    let definitionsPath = CommandLine.arguments[1]
    let outputPath = CommandLine.arguments[2]

    let definitionsURL = URL(fileURLWithPath: definitionsPath)
    let outputURL = URL(fileURLWithPath: outputPath)

    print("[ImGuiGenerator] Loading definitions from '\(definitionsURL.path)'...")
    let definitionsData = try Data(contentsOf: definitionsURL.appendingPathComponent("definitions.json"))
    let structsAndEnumsData = try Data(contentsOf: definitionsURL.appendingPathComponent("structs_and_enums.json"))

    let decoder = JSONDecoder()
    let definitions = try decoder.decode([String: [FunctionDef]].self, from: definitionsData)
    let structsAndEnums = try decoder.decode(StructsAndEnums.self, from: structsAndEnumsData)

    let fileManager = FileManager.default
    if !fileManager.fileExists(atPath: outputURL.path) {
        try fileManager.createDirectory(at: outputURL, withIntermediateDirectories: true)
    }

    print("[ImGuiGenerator] Generating Swifty Enums & OptionSets...")
    let enumsContent = EnumGenerator.generateEnums(from: structsAndEnums)
    let enumsOutputURL = outputURL.appendingPathComponent("ImGui+Enums.swift")
    try enumsContent.write(to: enumsOutputURL, atomically: true, encoding: .utf8)
    print("[ImGuiGenerator] Wrote '\(enumsOutputURL.path)'")

    print("[ImGuiGenerator] Generating Swifty Functions & Collecting Skipped API Records...")
    let (functionsContent, skippedReport) = try FunctionGenerator.generateFunctions(from: definitions)
    let functionsOutputURL = outputURL.appendingPathComponent("ImGui+Functions.swift")
    try functionsContent.write(to: functionsOutputURL, atomically: true, encoding: .utf8)
    print("[ImGuiGenerator] Wrote '\(functionsOutputURL.path)'")

    print("[ImGuiGenerator] Writing Skipped API Report (Total: \(skippedReport.totalDefinitions), Wrapped: \(skippedReport.totalWrapped), Skipped: \(skippedReport.totalSkipped))...")
    let encoder = JSONEncoder()
    encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
    let reportData = try encoder.encode(skippedReport)
    let reportOutputURL = outputURL.appendingPathComponent("skipped_apis.json")
    try reportData.write(to: reportOutputURL)
    print("[ImGuiGenerator] Wrote '\(reportOutputURL.path)'")

    print("[ImGuiGenerator] Generation completed successfully!")
}

do {
    try runGenerator()
} catch {
    // generate-swift-api.sh drops the standard output.
    FileHandle.standardError.write(Data("[ImGuiGenerator] Error: \(error)\n".utf8))
    exit(EXIT_FAILURE)
}
