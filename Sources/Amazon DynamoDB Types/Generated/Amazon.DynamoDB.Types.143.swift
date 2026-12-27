import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicaGlobalSecondaryIndexSettingsUpdate: Hashable, Sendable, JSON.Coded {
        @Named("IndexName")
        public var indexName: String
        @Named("ProvisionedReadCapacityUnits")
        public var provisionedReadCapacityUnits: Int64?
        @Named("ProvisionedReadCapacityAutoScalingSettingsUpdate")
        public var provisionedReadCapacityAutoScalingSettingsUpdate: Amazon.DynamoDB.AutoScalingSettingsUpdate?

        public init(indexName: String, provisionedReadCapacityUnits: Int64? = nil, provisionedReadCapacityAutoScalingSettingsUpdate: Amazon.DynamoDB.AutoScalingSettingsUpdate? = nil) {
            self.indexName = indexName
            self.provisionedReadCapacityUnits = provisionedReadCapacityUnits
            self.provisionedReadCapacityAutoScalingSettingsUpdate = provisionedReadCapacityAutoScalingSettingsUpdate
        }
    }
}
