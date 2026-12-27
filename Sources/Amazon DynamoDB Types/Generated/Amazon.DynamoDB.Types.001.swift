import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchStatementRequest: Hashable, Sendable, JSON.Coded {
        @Named("Statement")
        public var statement: String
        @Named("Parameters")
        public var parameters: [Amazon.DynamoDB.AttributeValue]?
        @Named("ConsistentRead")
        public var consistentRead: Bool?
        @Named("ReturnValuesOnConditionCheckFailure")
        public var returnValuesOnConditionCheckFailure: Amazon.DynamoDB.BatchStatementRequest.ReturnValuesOnConditionCheckFailure?

        public init(
            statement: String,
            parameters: [Amazon.DynamoDB.AttributeValue]? = nil,
            consistentRead: Bool? = nil,
            returnValuesOnConditionCheckFailure: Amazon.DynamoDB.BatchStatementRequest.ReturnValuesOnConditionCheckFailure? = nil
        ) {
            self.statement = statement
            self.parameters = parameters
            self.consistentRead = consistentRead
            self.returnValuesOnConditionCheckFailure = returnValuesOnConditionCheckFailure
        }
    }
}

extension Amazon.DynamoDB.BatchStatementRequest.ReturnValuesOnConditionCheckFailure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_OLD": .allOld
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allOld: "ALL_OLD"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.BatchStatementRequest {
    public enum ReturnValuesOnConditionCheckFailure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allOld
        case none
        case other(String)
    }
}
