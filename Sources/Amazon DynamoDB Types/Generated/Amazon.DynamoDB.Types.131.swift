import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalTable: Hashable, Sendable, JSON.Coded {
        @Named("GlobalTableName")
        public var globalTableName: String?
        @Named("ReplicationGroup")
        public var replicationGroup: [Amazon.DynamoDB.Replica]?

        public init(globalTableName: String? = nil, replicationGroup: [Amazon.DynamoDB.Replica]? = nil) {
            self.globalTableName = globalTableName
            self.replicationGroup = replicationGroup
        }
    }
}
