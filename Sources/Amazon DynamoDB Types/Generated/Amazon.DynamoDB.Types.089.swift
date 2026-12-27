import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttributeValueUpdate: Hashable, Sendable, JSON.Coded {
        @Named("Value")
        public var value: Amazon.DynamoDB.AttributeValue?
        @Named("Action")
        public var action: Amazon.DynamoDB.AttributeValueUpdate.Action?

        public init(value: Amazon.DynamoDB.AttributeValue? = nil, action: Amazon.DynamoDB.AttributeValueUpdate.Action? = nil) {
            self.value = value
            self.action = action
        }
    }
}

extension Amazon.DynamoDB.AttributeValueUpdate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADD": .add
            case "PUT": .put
            case "DELETE": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "ADD"
        case .put: "PUT"
        case .delete: "DELETE"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.AttributeValueUpdate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case put
        case delete
        case other(String)
    }
}
