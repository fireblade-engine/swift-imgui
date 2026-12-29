import Foundation

public struct CEnumItem: Codable, Sendable {
    public let name: String
    public let value: String
    public let calc_value: Int64?
    public let comment: String?
}

public struct CStructField: Codable, Sendable {
    public let name: String
    public let type: String
    public let template_type: String?
    public let size: Int?
}

public struct CStructDef: Codable, Sendable {
    public let name: String
    public let fields: [CStructField]?
}

public struct StructsAndEnums: Codable, Sendable {
    public let enums: [String: [CEnumItem]]
    public let opaque_structs: [String]?
}

public struct FunctionArg: Codable, Sendable {
    public let name: String?
    public let type: String
    public let custom_type: String?
    public let ret: String?
    public let signature: String?

    public init(name: String? = nil, type: String, custom_type: String? = nil, ret: String? = nil, signature: String? = nil) {
        self.name = name
        self.type = type
        self.custom_type = custom_type
        self.ret = ret
        self.signature = signature
    }
}

public struct FunctionDef: Codable, Sendable {
    public let cimguiname: String
    public let ov_cimguiname: String?
    public let funcname: String?
    let stname: String?
    public let namespace: String?
    public let ret: String?
    public let signature: String?
    public let args: String?
    public let argsT: [FunctionArg]?
    public let defaults: [String: String]?
    public let constructor: Bool?
    public let destructor: Bool?
    public let location: String?
    /// Set on the zero-argument variants (`igText0`) that cimgui adds next to each variadic function.
    public var isVARG0: Bool?
}

public typealias Definitions = [String: [FunctionDef]]

public struct SkippedAPIRecord: Codable, Sendable {
    public let cFunctionName: String
    public let originalSignature: String?
    public let location: String?
    public let reasonCategory: String
    public let reasonDetails: String

    public init(cFunctionName: String, originalSignature: String?, location: String?, reasonCategory: String, reasonDetails: String) {
        self.cFunctionName = cFunctionName
        self.originalSignature = originalSignature
        self.location = location
        self.reasonCategory = reasonCategory
        self.reasonDetails = reasonDetails
    }
}

public struct SkippedAPIReport: Codable, Sendable {
    public let timestamp: String
    public let totalDefinitions: Int
    public let totalWrapped: Int
    public let totalSkipped: Int
    public let skippedByCategory: [String: Int]
    public let skippedAPIs: [SkippedAPIRecord]

    public init(timestamp: String, totalDefinitions: Int, totalWrapped: Int, totalSkipped: Int, skippedByCategory: [String: Int], skippedAPIs: [SkippedAPIRecord]) {
        self.timestamp = timestamp
        self.totalDefinitions = totalDefinitions
        self.totalWrapped = totalWrapped
        self.totalSkipped = totalSkipped
        self.skippedByCategory = skippedByCategory
        self.skippedAPIs = skippedAPIs
    }
}
