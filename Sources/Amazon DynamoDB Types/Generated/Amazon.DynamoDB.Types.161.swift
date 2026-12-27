import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalSecondaryIndexDescription: Hashable, Sendable, JSON.Coded {
        @Named("IndexName")
        public var indexName: String?
        @Named("KeySchema")
        public var keySchema: [Amazon.DynamoDB.KeySchemaElement]?
        @Named("Projection")
        public var projection: Amazon.DynamoDB.Projection?
        @Named("IndexSizeBytes")
        public var indexSizeBytes: Int64?
        @Named("ItemCount")
        public var itemCount: Int64?
        @Named("IndexArn")
        public var indexArn: String?

        public init(
            indexName: String? = nil,
            keySchema: [Amazon.DynamoDB.KeySchemaElement]? = nil,
            projection: Amazon.DynamoDB.Projection? = nil,
            indexSizeBytes: Int64? = nil,
            itemCount: Int64? = nil,
            indexArn: String? = nil
        ) {
            self.indexName = indexName
            self.keySchema = keySchema
            self.projection = projection
            self.indexSizeBytes = indexSizeBytes
            self.itemCount = itemCount
            self.indexArn = indexArn
        }
    }
}
