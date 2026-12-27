import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteGlobalSecondaryIndexAction: Hashable, Sendable, JSON.Coded {
        @Named("IndexName")
        public var indexName: String

        public init(indexName: String) {
            self.indexName = indexName
        }
    }
}
