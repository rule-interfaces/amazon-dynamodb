import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeysAndAttributes: Hashable, Sendable, JSON.Coded {
        @Named("Keys")
        public var keys: [[String: Amazon.DynamoDB.AttributeValue]]
        @Named("AttributesToGet")
        public var attributesToGet: [String]?
        @Named("ConsistentRead")
        public var consistentRead: Bool?
        @Named("ProjectionExpression")
        public var projectionExpression: String?
        @Named("ExpressionAttributeNames")
        public var expressionAttributeNames: [String: String]?

        public init(
            keys: [[String: Amazon.DynamoDB.AttributeValue]],
            attributesToGet: [String]? = nil,
            consistentRead: Bool? = nil,
            projectionExpression: String? = nil,
            expressionAttributeNames: [String: String]? = nil
        ) {
            self.keys = keys
            self.attributesToGet = attributesToGet
            self.consistentRead = consistentRead
            self.projectionExpression = projectionExpression
            self.expressionAttributeNames = expressionAttributeNames
        }
    }
}
