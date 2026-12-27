import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchExecuteStatementOutput: Hashable, Sendable, JSON.Coded {
        @Named("Responses")
        public var responses: [Amazon.DynamoDB.BatchStatementResponse]?
        @Named("ConsumedCapacity")
        public var consumedCapacity: [Amazon.DynamoDB.ConsumedCapacity]?

        public init(responses: [Amazon.DynamoDB.BatchStatementResponse]? = nil, consumedCapacity: [Amazon.DynamoDB.ConsumedCapacity]? = nil) {
            self.responses = responses
            self.consumedCapacity = consumedCapacity
        }
    }
}
