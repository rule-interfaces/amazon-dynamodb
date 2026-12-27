import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalTableGlobalSecondaryIndexSettingsUpdate: Hashable, Sendable, JSON.Coded {
        @Named("IndexName")
        public var indexName: String
        @Named("ProvisionedWriteCapacityUnits")
        public var provisionedWriteCapacityUnits: Int64?
        @Named("ProvisionedWriteCapacityAutoScalingSettingsUpdate")
        public var provisionedWriteCapacityAutoScalingSettingsUpdate: Amazon.DynamoDB.AutoScalingSettingsUpdate?

        public init(indexName: String, provisionedWriteCapacityUnits: Int64? = nil, provisionedWriteCapacityAutoScalingSettingsUpdate: Amazon.DynamoDB.AutoScalingSettingsUpdate? = nil) {
            self.indexName = indexName
            self.provisionedWriteCapacityUnits = provisionedWriteCapacityUnits
            self.provisionedWriteCapacityAutoScalingSettingsUpdate = provisionedWriteCapacityAutoScalingSettingsUpdate
        }
    }
}
