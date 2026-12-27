import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteRequest: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: [String: Amazon.DynamoDB.AttributeValue]

        public init(key: [String: Amazon.DynamoDB.AttributeValue]) {
            self.key = key
        }
    }
}
