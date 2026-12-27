import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemResponse: Hashable, Sendable, JSON.Coded {
        @Named("Item")
        public var item: [String: Amazon.DynamoDB.AttributeValue]?

        public init(item: [String: Amazon.DynamoDB.AttributeValue]? = nil) {
            self.item = item
        }
    }
}
