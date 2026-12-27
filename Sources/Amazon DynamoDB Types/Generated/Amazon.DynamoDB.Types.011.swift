import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttributeDefinition: Hashable, Sendable, JSON.Coded {
        @Named("AttributeName")
        public var attributeName: String
        @Named("AttributeType")
        public var attributeType: Amazon.DynamoDB.AttributeDefinition.AttributeType

        public init(attributeName: String, attributeType: Amazon.DynamoDB.AttributeDefinition.AttributeType) {
            self.attributeName = attributeName
            self.attributeType = attributeType
        }
    }
}

extension Amazon.DynamoDB.AttributeDefinition.AttributeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "S": .s
            case "N": .n
            case "B": .b
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .s: "S"
        case .n: "N"
        case .b: "B"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.AttributeDefinition {
    public enum AttributeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s
        case n
        case b
        case other(String)
    }
}
