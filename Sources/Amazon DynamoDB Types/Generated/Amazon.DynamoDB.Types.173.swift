import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkOperationUsage: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String?
        @Named("BulkPutBytes")
        public var bulkPutBytes: Int64?
        @Named("Table")
        public var table: Amazon.DynamoDB.BulkOperationBytes?
        @Named("LocalSecondaryIndexes")
        public var localSecondaryIndexes: [String: Amazon.DynamoDB.BulkOperationBytes]?
        @Named("GlobalSecondaryIndexes")
        public var globalSecondaryIndexes: [String: Amazon.DynamoDB.BulkOperationBytes]?
        @Named("VectorIndexes")
        public var vectorIndexes: [String: Amazon.DynamoDB.BulkOperationVectorBytes]?

        public init(
            tableName: String? = nil,
            bulkPutBytes: Int64? = nil,
            table: Amazon.DynamoDB.BulkOperationBytes? = nil,
            localSecondaryIndexes: [String: Amazon.DynamoDB.BulkOperationBytes]? = nil,
            globalSecondaryIndexes: [String: Amazon.DynamoDB.BulkOperationBytes]? = nil,
            vectorIndexes: [String: Amazon.DynamoDB.BulkOperationVectorBytes]? = nil
        ) {
            self.tableName = tableName
            self.bulkPutBytes = bulkPutBytes
            self.table = table
            self.localSecondaryIndexes = localSecondaryIndexes
            self.globalSecondaryIndexes = globalSecondaryIndexes
            self.vectorIndexes = vectorIndexes
        }
    }
}
