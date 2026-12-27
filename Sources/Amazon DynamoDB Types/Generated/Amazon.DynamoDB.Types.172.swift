import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkOperationTableDetail: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String?
        @Named("TableId")
        public var tableId: String?

        public init(tableName: String? = nil, tableId: String? = nil) {
            self.tableName = tableName
            self.tableId = tableId
        }
    }
}
