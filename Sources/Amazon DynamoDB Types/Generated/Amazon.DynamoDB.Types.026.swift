import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteItemOutput: Hashable, Sendable, JSON.Coded {
        @Named("Attributes")
        public var attributes: [String: Amazon.DynamoDB.AttributeValue]?
        @Named("ConsumedCapacity")
        public var consumedCapacity: Amazon.DynamoDB.ConsumedCapacity?
        @Named("ItemCollectionMetrics")
        public var itemCollectionMetrics: Amazon.DynamoDB.ItemCollectionMetrics?

        public init(
            attributes: [String: Amazon.DynamoDB.AttributeValue]? = nil,
            consumedCapacity: Amazon.DynamoDB.ConsumedCapacity? = nil,
            itemCollectionMetrics: Amazon.DynamoDB.ItemCollectionMetrics? = nil
        ) {
            self.attributes = attributes
            self.consumedCapacity = consumedCapacity
            self.itemCollectionMetrics = itemCollectionMetrics
        }
    }
}
