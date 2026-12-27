import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchWriteItemOutput: Hashable, Sendable, JSON.Coded {
        @Named("UnprocessedItems")
        public var unprocessedItems: [String: [Amazon.DynamoDB.WriteRequest]]?
        @Named("ItemCollectionMetrics")
        public var itemCollectionMetrics: [String: [Amazon.DynamoDB.ItemCollectionMetrics]]?
        @Named("ConsumedCapacity")
        public var consumedCapacity: [Amazon.DynamoDB.ConsumedCapacity]?

        public init(
            unprocessedItems: [String: [Amazon.DynamoDB.WriteRequest]]? = nil,
            itemCollectionMetrics: [String: [Amazon.DynamoDB.ItemCollectionMetrics]]? = nil,
            consumedCapacity: [Amazon.DynamoDB.ConsumedCapacity]? = nil
        ) {
            self.unprocessedItems = unprocessedItems
            self.itemCollectionMetrics = itemCollectionMetrics
            self.consumedCapacity = consumedCapacity
        }
    }
}
