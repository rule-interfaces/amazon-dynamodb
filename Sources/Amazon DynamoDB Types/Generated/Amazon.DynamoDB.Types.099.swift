import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicaAutoScalingUpdate: Hashable, Sendable, JSON.Coded {
        @Named("RegionName")
        public var regionName: String
        @Named("ReplicaGlobalSecondaryIndexUpdates")
        public var replicaGlobalSecondaryIndexUpdates: [Amazon.DynamoDB.ReplicaGlobalSecondaryIndexAutoScalingUpdate]?
        @Named("ReplicaProvisionedReadCapacityAutoScalingUpdate")
        public var replicaProvisionedReadCapacityAutoScalingUpdate: Amazon.DynamoDB.AutoScalingSettingsUpdate?

        public init(
            regionName: String,
            replicaGlobalSecondaryIndexUpdates: [Amazon.DynamoDB.ReplicaGlobalSecondaryIndexAutoScalingUpdate]? = nil,
            replicaProvisionedReadCapacityAutoScalingUpdate: Amazon.DynamoDB.AutoScalingSettingsUpdate? = nil
        ) {
            self.regionName = regionName
            self.replicaGlobalSecondaryIndexUpdates = replicaGlobalSecondaryIndexUpdates
            self.replicaProvisionedReadCapacityAutoScalingUpdate = replicaProvisionedReadCapacityAutoScalingUpdate
        }
    }
}
