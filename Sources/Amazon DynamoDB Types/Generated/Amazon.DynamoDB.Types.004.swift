import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchGetItemOutput: Hashable, Sendable, JSON.Coded {
        @Named("Responses")
        public var responses: [String: [[String: Amazon.DynamoDB.AttributeValue]]]?
        @Named("UnprocessedKeys")
        public var unprocessedKeys: [String: Amazon.DynamoDB.KeysAndAttributes]?
        @Named("ConsumedCapacity")
        public var consumedCapacity: [Amazon.DynamoDB.ConsumedCapacity]?

        public init(
            responses: [String: [[String: Amazon.DynamoDB.AttributeValue]]]? = nil,
            unprocessedKeys: [String: Amazon.DynamoDB.KeysAndAttributes]? = nil,
            consumedCapacity: [Amazon.DynamoDB.ConsumedCapacity]? = nil
        ) {
            self.responses = responses
            self.unprocessedKeys = unprocessedKeys
            self.consumedCapacity = consumedCapacity
        }
    }
}
