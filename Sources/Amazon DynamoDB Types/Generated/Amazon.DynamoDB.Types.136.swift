import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionCheck: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: [String: Amazon.DynamoDB.AttributeValue]
        @Named("TableName")
        public var tableName: String
        @Named("ConditionExpression")
        public var conditionExpression: String
        @Named("ExpressionAttributeNames")
        public var expressionAttributeNames: [String: String]?
        @Named("ExpressionAttributeValues")
        public var expressionAttributeValues: [String: Amazon.DynamoDB.AttributeValue]?
        @Named("ReturnValuesOnConditionCheckFailure")
        public var returnValuesOnConditionCheckFailure: Amazon.DynamoDB.ConditionCheck.ReturnValuesOnConditionCheckFailure?

        public init(
            key: [String: Amazon.DynamoDB.AttributeValue],
            tableName: String,
            conditionExpression: String,
            expressionAttributeNames: [String: String]? = nil,
            expressionAttributeValues: [String: Amazon.DynamoDB.AttributeValue]? = nil,
            returnValuesOnConditionCheckFailure: Amazon.DynamoDB.ConditionCheck.ReturnValuesOnConditionCheckFailure? = nil
        ) {
            self.key = key
            self.tableName = tableName
            self.conditionExpression = conditionExpression
            self.expressionAttributeNames = expressionAttributeNames
            self.expressionAttributeValues = expressionAttributeValues
            self.returnValuesOnConditionCheckFailure = returnValuesOnConditionCheckFailure
        }
    }
}

extension Amazon.DynamoDB.ConditionCheck.ReturnValuesOnConditionCheckFailure {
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

extension Amazon.DynamoDB.ConditionCheck {
    public enum ReturnValuesOnConditionCheckFailure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allOld
        case none
        case other(String)
    }
}
