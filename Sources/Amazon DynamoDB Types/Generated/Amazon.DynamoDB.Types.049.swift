import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterSpecification: Hashable, Sendable, JSON.Coded {
        @Named("FilterExpression")
        public var filterExpression: String?
        @Named("ProjectionExpression")
        public var projectionExpression: String?
        @Named("KeyConditionExpression")
        public var keyConditionExpression: String?
        @Named("ExpressionAttributeNames")
        public var expressionAttributeNames: [String: String]?
        @Named("ExpressionAttributeValues")
        public var expressionAttributeValues: [String: Amazon.DynamoDB.AttributeValue]?

        public init(
            filterExpression: String? = nil,
            projectionExpression: String? = nil,
            keyConditionExpression: String? = nil,
            expressionAttributeNames: [String: String]? = nil,
            expressionAttributeValues: [String: Amazon.DynamoDB.AttributeValue]? = nil
        ) {
            self.filterExpression = filterExpression
            self.projectionExpression = projectionExpression
            self.keyConditionExpression = keyConditionExpression
            self.expressionAttributeNames = expressionAttributeNames
            self.expressionAttributeValues = expressionAttributeValues
        }
    }
}
