import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactWriteItemsOutput: Hashable, Sendable, JSON.Coded {
        @Named("ConsumedCapacity")
        public var consumedCapacity: [Amazon.DynamoDB.ConsumedCapacity]?
        @Named("ItemCollectionMetrics")
        public var itemCollectionMetrics: [String: [Amazon.DynamoDB.ItemCollectionMetrics]]?

        public init(consumedCapacity: [Amazon.DynamoDB.ConsumedCapacity]? = nil, itemCollectionMetrics: [String: [Amazon.DynamoDB.ItemCollectionMetrics]]? = nil) {
            self.consumedCapacity = consumedCapacity
            self.itemCollectionMetrics = itemCollectionMetrics
        }
    }
}
