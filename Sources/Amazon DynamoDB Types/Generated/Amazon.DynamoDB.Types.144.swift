import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateGlobalSecondaryIndexAction: Hashable, Sendable, JSON.Coded {
        @Named("IndexName")
        public var indexName: String
        @Named("ProvisionedThroughput")
        public var provisionedThroughput: Amazon.DynamoDB.ProvisionedThroughput?
        @Named("OnDemandThroughput")
        public var onDemandThroughput: Amazon.DynamoDB.OnDemandThroughput?
        @Named("WarmThroughput")
        public var warmThroughput: Amazon.DynamoDB.WarmThroughput?

        public init(
            indexName: String,
            provisionedThroughput: Amazon.DynamoDB.ProvisionedThroughput? = nil,
            onDemandThroughput: Amazon.DynamoDB.OnDemandThroughput? = nil,
            warmThroughput: Amazon.DynamoDB.WarmThroughput? = nil
        ) {
            self.indexName = indexName
            self.provisionedThroughput = provisionedThroughput
            self.onDemandThroughput = onDemandThroughput
            self.warmThroughput = warmThroughput
        }
    }
}
