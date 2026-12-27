import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecuteStatementOutput: Hashable, Sendable, JSON.Coded {
        @Named("Items")
        public var items: [[String: Amazon.DynamoDB.AttributeValue]]?
        @Named("NextToken")
        public var nextToken: String?
        @Named("ConsumedCapacity")
        public var consumedCapacity: Amazon.DynamoDB.ConsumedCapacity?
        @Named("LastEvaluatedKey")
        public var lastEvaluatedKey: [String: Amazon.DynamoDB.AttributeValue]?

        public init(
            items: [[String: Amazon.DynamoDB.AttributeValue]]? = nil,
            nextToken: String? = nil,
            consumedCapacity: Amazon.DynamoDB.ConsumedCapacity? = nil,
            lastEvaluatedKey: [String: Amazon.DynamoDB.AttributeValue]? = nil
        ) {
            self.items = items
            self.nextToken = nextToken
            self.consumedCapacity = consumedCapacity
            self.lastEvaluatedKey = lastEvaluatedKey
        }
    }
}
