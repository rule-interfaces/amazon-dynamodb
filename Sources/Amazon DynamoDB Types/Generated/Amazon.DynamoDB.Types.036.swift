import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeGlobalTableSettingsOutput: Hashable, Sendable, JSON.Coded {
        @Named("GlobalTableName")
        public var globalTableName: String?
        @Named("ReplicaSettings")
        public var replicaSettings: [Amazon.DynamoDB.ReplicaSettingsDescription]?

        public init(globalTableName: String? = nil, replicaSettings: [Amazon.DynamoDB.ReplicaSettingsDescription]? = nil) {
            self.globalTableName = globalTableName
            self.replicaSettings = replicaSettings
        }
    }
}
