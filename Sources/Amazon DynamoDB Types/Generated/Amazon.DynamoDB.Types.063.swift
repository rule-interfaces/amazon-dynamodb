import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTablesOutput: Hashable, Sendable, JSON.Coded {
        @Named("TableNames")
        public var tableNames: [String]?
        @Named("LastEvaluatedTableName")
        public var lastEvaluatedTableName: String?

        public init(tableNames: [String]? = nil, lastEvaluatedTableName: String? = nil) {
            self.tableNames = tableNames
            self.lastEvaluatedTableName = lastEvaluatedTableName
        }
    }
}
