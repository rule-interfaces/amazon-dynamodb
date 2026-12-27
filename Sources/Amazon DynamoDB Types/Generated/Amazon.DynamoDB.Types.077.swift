import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactGetItemsOutput: Hashable, Sendable, JSON.Coded {
        @Named("ConsumedCapacity")
        public var consumedCapacity: [Amazon.DynamoDB.ConsumedCapacity]?
        @Named("Responses")
        public var responses: [Amazon.DynamoDB.ItemResponse]?

        public init(consumedCapacity: [Amazon.DynamoDB.ConsumedCapacity]? = nil, responses: [Amazon.DynamoDB.ItemResponse]? = nil) {
            self.consumedCapacity = consumedCapacity
            self.responses = responses
        }
    }
}
