import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalSecondaryIndexDescription: Hashable, Sendable, JSON.Coded {
        @Named("IndexName")
        public var indexName: String?
        @Named("KeySchema")
        public var keySchema: [Amazon.DynamoDB.KeySchemaElement]?
        @Named("Projection")
        public var projection: Amazon.DynamoDB.Projection?
        @Named("IndexStatus")
        public var indexStatus: Amazon.DynamoDB.GlobalSecondaryIndexDescription.IndexStatus?
        @Named("Backfilling")
        public var backfilling: Bool?
        @Named("ProvisionedThroughput")
        public var provisionedThroughput: Amazon.DynamoDB.ProvisionedThroughputDescription?
        @Named("IndexSizeBytes")
        public var indexSizeBytes: Int64?
        @Named("ItemCount")
        public var itemCount: Int64?
        @Named("IndexArn")
        public var indexArn: String?
        @Named("OnDemandThroughput")
        public var onDemandThroughput: Amazon.DynamoDB.OnDemandThroughput?
        @Named("WarmThroughput")
        public var warmThroughput: Amazon.DynamoDB.GlobalSecondaryIndexWarmThroughputDescription?

        public init(
            indexName: String? = nil,
            keySchema: [Amazon.DynamoDB.KeySchemaElement]? = nil,
            projection: Amazon.DynamoDB.Projection? = nil,
            indexStatus: Amazon.DynamoDB.GlobalSecondaryIndexDescription.IndexStatus? = nil,
            backfilling: Bool? = nil,
            provisionedThroughput: Amazon.DynamoDB.ProvisionedThroughputDescription? = nil,
            indexSizeBytes: Int64? = nil,
            itemCount: Int64? = nil,
            indexArn: String? = nil,
            onDemandThroughput: Amazon.DynamoDB.OnDemandThroughput? = nil,
            warmThroughput: Amazon.DynamoDB.GlobalSecondaryIndexWarmThroughputDescription? = nil
        ) {
            self.indexName = indexName
            self.keySchema = keySchema
            self.projection = projection
            self.indexStatus = indexStatus
            self.backfilling = backfilling
            self.provisionedThroughput = provisionedThroughput
            self.indexSizeBytes = indexSizeBytes
            self.itemCount = itemCount
            self.indexArn = indexArn
            self.onDemandThroughput = onDemandThroughput
            self.warmThroughput = warmThroughput
        }
    }
}

extension Amazon.DynamoDB.GlobalSecondaryIndexDescription.IndexStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATING": .creating
            case "UPDATING": .updating
            case "DELETING": .deleting
            case "ACTIVE": .active
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creating: "CREATING"
        case .updating: "UPDATING"
        case .deleting: "DELETING"
        case .active: "ACTIVE"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.GlobalSecondaryIndexDescription {
    public enum IndexStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case updating
        case deleting
        case active
        case other(String)
    }
}
