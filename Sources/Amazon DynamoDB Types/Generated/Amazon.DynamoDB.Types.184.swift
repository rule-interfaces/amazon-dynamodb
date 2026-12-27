import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalSecondaryIndexInfo: Hashable, Sendable, JSON.Coded {
        @Named("IndexName")
        public var indexName: String?
        @Named("KeySchema")
        public var keySchema: [Amazon.DynamoDB.KeySchemaElement]?
        @Named("Projection")
        public var projection: Amazon.DynamoDB.Projection?

        public init(indexName: String? = nil, keySchema: [Amazon.DynamoDB.KeySchemaElement]? = nil, projection: Amazon.DynamoDB.Projection? = nil) {
            self.indexName = indexName
            self.keySchema = keySchema
            self.projection = projection
        }
    }
}
