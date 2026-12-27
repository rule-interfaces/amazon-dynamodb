import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateReplicationGroupMemberAction: Hashable, Sendable, JSON.Coded {
        @Named("RegionName")
        public var regionName: String
        @Named("KMSMasterKeyId")
        public var kmsMasterKeyId: String?
        @Named("ProvisionedThroughputOverride")
        public var provisionedThroughputOverride: Amazon.DynamoDB.ProvisionedThroughputOverride?
        @Named("OnDemandThroughputOverride")
        public var onDemandThroughputOverride: Amazon.DynamoDB.OnDemandThroughputOverride?
        @Named("GlobalSecondaryIndexes")
        public var globalSecondaryIndexes: [Amazon.DynamoDB.ReplicaGlobalSecondaryIndex]?
        @Named("TableClassOverride")
        public var tableClassOverride: Amazon.DynamoDB.UpdateReplicationGroupMemberAction.TableClassOverride?

        public init(
            regionName: String,
            kmsMasterKeyId: String? = nil,
            provisionedThroughputOverride: Amazon.DynamoDB.ProvisionedThroughputOverride? = nil,
            onDemandThroughputOverride: Amazon.DynamoDB.OnDemandThroughputOverride? = nil,
            globalSecondaryIndexes: [Amazon.DynamoDB.ReplicaGlobalSecondaryIndex]? = nil,
            tableClassOverride: Amazon.DynamoDB.UpdateReplicationGroupMemberAction.TableClassOverride? = nil
        ) {
            self.regionName = regionName
            self.kmsMasterKeyId = kmsMasterKeyId
            self.provisionedThroughputOverride = provisionedThroughputOverride
            self.onDemandThroughputOverride = onDemandThroughputOverride
            self.globalSecondaryIndexes = globalSecondaryIndexes
            self.tableClassOverride = tableClassOverride
        }
    }
}

extension Amazon.DynamoDB.UpdateReplicationGroupMemberAction.TableClassOverride {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "STANDARD_INFREQUENT_ACCESS": .standardInfrequentAccess
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .standardInfrequentAccess: "STANDARD_INFREQUENT_ACCESS"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.UpdateReplicationGroupMemberAction {
    public enum TableClassOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case standardInfrequentAccess
        case other(String)
    }
}
