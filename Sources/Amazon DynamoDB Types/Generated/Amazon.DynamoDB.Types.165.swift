import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SSEDescription: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: Amazon.DynamoDB.SSEDescription.Status?
        @Named("SSEType")
        public var sseType: Amazon.DynamoDB.SSEDescription.SSEType?
        @Named("KMSMasterKeyArn")
        public var kmsMasterKeyArn: String?
        @Named("InaccessibleEncryptionDateTime")
        public var inaccessibleEncryptionDateTime: Double?

        public init(
            status: Amazon.DynamoDB.SSEDescription.Status? = nil,
            sseType: Amazon.DynamoDB.SSEDescription.SSEType? = nil,
            kmsMasterKeyArn: String? = nil,
            inaccessibleEncryptionDateTime: Double? = nil
        ) {
            self.status = status
            self.sseType = sseType
            self.kmsMasterKeyArn = kmsMasterKeyArn
            self.inaccessibleEncryptionDateTime = inaccessibleEncryptionDateTime
        }
    }
}

extension Amazon.DynamoDB.SSEDescription.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLING": .enabling
            case "ENABLED": .enabled
            case "DISABLING": .disabling
            case "DISABLED": .disabled
            case "UPDATING": .updating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabling: "ENABLING"
        case .enabled: "ENABLED"
        case .disabling: "DISABLING"
        case .disabled: "DISABLED"
        case .updating: "UPDATING"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.SSEDescription.SSEType {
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

extension Amazon.DynamoDB.SSEDescription {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabling
        case enabled
        case disabling
        case disabled
        case updating
        case other(String)
    }
}

extension Amazon.DynamoDB.SSEDescription {
    public enum SSEType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case kms
        case other(String)
    }
}
