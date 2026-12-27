import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchStatementResponse: Hashable, Sendable, JSON.Coded {
        @Named("Error")
        public var error: Amazon.DynamoDB.BatchStatementError?
        @Named("TableName")
        public var tableName: String?
        @Named("Item")
        public var item: [String: Amazon.DynamoDB.AttributeValue]?

        public init(error: Amazon.DynamoDB.BatchStatementError? = nil, tableName: String? = nil, item: [String: Amazon.DynamoDB.AttributeValue]? = nil) {
            self.error = error
            self.tableName = tableName
            self.item = item
        }
    }
}
