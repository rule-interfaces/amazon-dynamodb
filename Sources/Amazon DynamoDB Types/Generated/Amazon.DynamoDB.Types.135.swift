import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: [String: Amazon.DynamoDB.AttributeValue]
        @Named("TableName")
        public var tableName: String
        @Named("ProjectionExpression")
        public var projectionExpression: String?
        @Named("ExpressionAttributeNames")
        public var expressionAttributeNames: [String: String]?

        public init(key: [String: Amazon.DynamoDB.AttributeValue], tableName: String, projectionExpression: String? = nil, expressionAttributeNames: [String: String]? = nil) {
            self.key = key
            self.tableName = tableName
            self.projectionExpression = projectionExpression
            self.expressionAttributeNames = expressionAttributeNames
        }
    }
}
