import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicaGlobalSecondaryIndexAutoScalingUpdate: Hashable, Sendable, JSON.Coded {
        @Named("IndexName")
        public var indexName: String?
        @Named("ProvisionedReadCapacityAutoScalingUpdate")
        public var provisionedReadCapacityAutoScalingUpdate: Amazon.DynamoDB.AutoScalingSettingsUpdate?

        public init(indexName: String? = nil, provisionedReadCapacityAutoScalingUpdate: Amazon.DynamoDB.AutoScalingSettingsUpdate? = nil) {
            self.indexName = indexName
            self.provisionedReadCapacityAutoScalingUpdate = provisionedReadCapacityAutoScalingUpdate
        }
    }
}
