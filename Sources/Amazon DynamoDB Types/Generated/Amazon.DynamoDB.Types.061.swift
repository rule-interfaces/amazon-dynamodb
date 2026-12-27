import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListGlobalTablesOutput: Hashable, Sendable, JSON.Coded {
        @Named("GlobalTables")
        public var globalTables: [Amazon.DynamoDB.GlobalTable]?
        @Named("LastEvaluatedGlobalTableName")
        public var lastEvaluatedGlobalTableName: String?

        public init(globalTables: [Amazon.DynamoDB.GlobalTable]? = nil, lastEvaluatedGlobalTableName: String? = nil) {
            self.globalTables = globalTables
            self.lastEvaluatedGlobalTableName = lastEvaluatedGlobalTableName
        }
    }
}
