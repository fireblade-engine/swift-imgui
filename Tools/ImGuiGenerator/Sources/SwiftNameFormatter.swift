import Foundation

public enum SwiftNameFormatter {
    private static let swiftKeywords: Set<String> = [
        "default", "in", "where", "for", "repeat", "while", "do", "switch", "case", "break",
        "continue", "return", "import", "typealias", "struct", "class", "enum", "protocol",
        "var", "let", "func", "init", "subscript", "self", "Self", "operator", "as", "is"
    ]

    public static func escapeKeyword(_ name: String) -> String {
        if swiftKeywords.contains(name) {
            return "`\(name)`"
        }
        return name
    }

    public static func formatEnumTypeName(_ cName: String) -> String {
        var name = cName
        if name.hasSuffix("_") {
            name = String(name.dropLast())
        }
        return name
    }

    public static func formatEnumItemName(_ fullItemName: String, prefix: String) -> String {
        var cleaned = fullItemName
        let cleanPrefix = prefix
        if cleaned.hasPrefix(cleanPrefix) {
            cleaned = String(cleaned.dropFirst(cleanPrefix.count))
        }
        if cleaned.hasPrefix("_") {
            cleaned = String(cleaned.dropFirst())
        }
        if cleaned.isEmpty {
            cleaned = fullItemName
        }

        // Format to lowerCamelCase
        var components = cleaned.components(separatedBy: "_").filter { !$0.isEmpty }
        if components.isEmpty {
            components = [cleaned]
        }

        var result = ""
        for (index, comp) in components.enumerated() {
            if index == 0 {
                let first = comp.prefix(1).lowercased()
                let rest = comp.dropFirst()
                result += first + rest
            } else {
                let first = comp.prefix(1).uppercased()
                let rest = comp.dropFirst()
                result += first + rest
            }
        }

        // Check if starts with digit
        if let firstChar = result.first, firstChar.isNumber {
            result = "num" + result
        }

        return escapeKeyword(result)
    }

    public static func formatFunctionName(_ rawName: String) -> String {
        var name = rawName
        if name.hasPrefix("ig") {
            name = String(name.dropFirst(2))
        } else if name.hasPrefix("ImGui_") {
            name = String(name.dropFirst(6))
        } else if let range = name.range(of: "_") {
            let prefix = String(name[..<range.lowerBound])
            if prefix.hasPrefix("Im") {
                name = String(name[range.upperBound...])
            }
        }

        let first = name.prefix(1).lowercased()
        let rest = name.dropFirst()
        return escapeKeyword(first + rest)
    }

    public static func formatParamName(_ rawName: String) -> String {
        var name = rawName
        if name.hasPrefix("p_") {
            name = String(name.dropFirst(2))
        } else if name.hasPrefix("out_") {
            name = String(name.dropFirst(4))
        }

        let components = name.components(separatedBy: "_").filter { !$0.isEmpty }
        var result = ""
        for (index, comp) in components.enumerated() {
            if index == 0 {
                result += comp.prefix(1).lowercased() + comp.dropFirst()
            } else {
                result += comp.prefix(1).uppercased() + comp.dropFirst()
            }
        }

        if result.isEmpty {
            result = "arg"
        }

        return escapeKeyword(result)
    }
}
