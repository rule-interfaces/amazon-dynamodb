import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeySchemaElement: Hashable, Sendable, JSON.Coded {
        @Named("AttributeName")
        public var attributeName: String
        @Named("KeyType")
        public var keyType: Amazon.DynamoDB.KeySchemaElement.KeyType

        public init(attributeName: String, keyType: Amazon.DynamoDB.KeySchemaElement.KeyType) {
            self.attributeName = attributeName
            self.keyType = keyType
        }
    }
}

extension Amazon.DynamoDB.KeySchemaElement.KeyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HASH": .hash
            case "RANGE": .range
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hash: "HASH"
        case .range: "RANGE"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.KeySchemaElement {
    public enum KeyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hash
        case range
        case other(String)
    }
}
