import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicaGlobalSecondaryIndex: Hashable, Sendable, JSON.Coded {
        @Named("IndexName")
        public var indexName: String
        @Named("ProvisionedThroughputOverride")
        public var provisionedThroughputOverride: Amazon.DynamoDB.ProvisionedThroughputOverride?
        @Named("OnDemandThroughputOverride")
        public var onDemandThroughputOverride: Amazon.DynamoDB.OnDemandThroughputOverride?

        public init(
            indexName: String,
            provisionedThroughputOverride: Amazon.DynamoDB.ProvisionedThroughputOverride? = nil,
            onDemandThroughputOverride: Amazon.DynamoDB.OnDemandThroughputOverride? = nil
        ) {
            self.indexName = indexName
            self.provisionedThroughputOverride = provisionedThroughputOverride
            self.onDemandThroughputOverride = onDemandThroughputOverride
        }
    }
}
