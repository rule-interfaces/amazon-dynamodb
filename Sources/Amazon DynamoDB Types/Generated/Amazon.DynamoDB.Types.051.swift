import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetItemOutput: Hashable, Sendable, JSON.Coded {
        @Named("Item")
        public var item: [String: Amazon.DynamoDB.AttributeValue]?
        @Named("ConsumedCapacity")
        public var consumedCapacity: Amazon.DynamoDB.ConsumedCapacity?

        public init(item: [String: Amazon.DynamoDB.AttributeValue]? = nil, consumedCapacity: Amazon.DynamoDB.ConsumedCapacity? = nil) {
            self.item = item
            self.consumedCapacity = consumedCapacity
        }
    }
}
