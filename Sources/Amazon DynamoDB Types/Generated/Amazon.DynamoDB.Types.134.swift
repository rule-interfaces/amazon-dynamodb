import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResultItem: Hashable, Sendable, JSON.Coded {
        @Named("Item")
        public var item: [String: Amazon.DynamoDB.AttributeValue]?
        @Named("Score")
        public var score: Double?

        public init(item: [String: Amazon.DynamoDB.AttributeValue]? = nil, score: Double? = nil) {
            self.item = item
            self.score = score
        }
    }
}
