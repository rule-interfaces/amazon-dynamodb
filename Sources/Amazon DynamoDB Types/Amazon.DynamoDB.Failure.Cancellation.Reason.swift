import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB.Failure.Cancellation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reason: Hashable, Sendable, JSON.Coded {
        @Named("Code")
        public var code: String?
        @Named("Message")
        public var message: String?
        @Named("Item")
        public var item: [String: Amazon.DynamoDB.AttributeValue]?

        public init(code: String? = nil, message: String? = nil, item: [String: Amazon.DynamoDB.AttributeValue]? = nil) {
            self.code = code
            self.message = message
            self.item = item
        }
    }
}
