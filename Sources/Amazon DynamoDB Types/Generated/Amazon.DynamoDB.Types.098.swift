import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalSecondaryIndexAutoScalingUpdate: Hashable, Sendable, JSON.Coded {
        @Named("IndexName")
        public var indexName: String?
        @Named("ProvisionedWriteCapacityAutoScalingUpdate")
        public var provisionedWriteCapacityAutoScalingUpdate: Amazon.DynamoDB.AutoScalingSettingsUpdate?

        public init(indexName: String? = nil, provisionedWriteCapacityAutoScalingUpdate: Amazon.DynamoDB.AutoScalingSettingsUpdate? = nil) {
            self.indexName = indexName
            self.provisionedWriteCapacityAutoScalingUpdate = provisionedWriteCapacityAutoScalingUpdate
        }
    }
}
