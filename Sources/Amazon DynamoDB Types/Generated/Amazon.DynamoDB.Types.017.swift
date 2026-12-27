import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SSESpecification: Hashable, Sendable, JSON.Coded {
        @Named("Enabled")
        public var enabled: Bool?
        @Named("SSEType")
        public var sseType: Amazon.DynamoDB.SSESpecification.SSEType?
        @Named("KMSMasterKeyId")
        public var kmsMasterKeyId: String?

        public init(enabled: Bool? = nil, sseType: Amazon.DynamoDB.SSESpecification.SSEType? = nil, kmsMasterKeyId: String? = nil) {
            self.enabled = enabled
            self.sseType = sseType
            self.kmsMasterKeyId = kmsMasterKeyId
        }
    }
}

extension Amazon.DynamoDB.SSESpecification.SSEType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "KMS": .kms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .kms: "KMS"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.SSESpecification {
    public enum SSEType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case kms
        case other(String)
    }
}
