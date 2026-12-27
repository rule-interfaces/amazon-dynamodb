import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryOutput: Hashable, Sendable, JSON.Coded {
        @Named("Items")
        public var items: [[String: Amazon.DynamoDB.AttributeValue]]?
        @Named("Count")
        public var count: Int32?
        @Named("ScannedCount")
        public var scannedCount: Int32?
        @Named("LastEvaluatedKey")
        public var lastEvaluatedKey: [String: Amazon.DynamoDB.AttributeValue]?
        @Named("ConsumedCapacity")
        public var consumedCapacity: Amazon.DynamoDB.ConsumedCapacity?

        public init(
            items: [[String: Amazon.DynamoDB.AttributeValue]]? = nil,
            count: Int32? = nil,
            scannedCount: Int32? = nil,
            lastEvaluatedKey: [String: Amazon.DynamoDB.AttributeValue]? = nil,
            consumedCapacity: Amazon.DynamoDB.ConsumedCapacity? = nil
        ) {
            self.items = items
            self.count = count
            self.scannedCount = scannedCount
            self.lastEvaluatedKey = lastEvaluatedKey
            self.consumedCapacity = consumedCapacity
        }
    }
}
