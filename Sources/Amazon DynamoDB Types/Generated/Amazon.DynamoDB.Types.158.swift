import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicaDescription: Hashable, Sendable, JSON.Coded {
        @Named("RegionName")
        public var regionName: String?
        @Named("ReplicaStatus")
        public var replicaStatus: Amazon.DynamoDB.ReplicaDescription.ReplicaStatus?
        @Named("ReplicaArn")
        public var replicaArn: String?
        @Named("ReplicaStatusDescription")
        public var replicaStatusDescription: String?
        @Named("ReplicaStatusPercentProgress")
        public var replicaStatusPercentProgress: String?
        @Named("KMSMasterKeyId")
        public var kmsMasterKeyId: String?
        @Named("ProvisionedThroughputOverride")
        public var provisionedThroughputOverride: Amazon.DynamoDB.ProvisionedThroughputOverride?
        @Named("OnDemandThroughputOverride")
        public var onDemandThroughputOverride: Amazon.DynamoDB.OnDemandThroughputOverride?
        @Named("WarmThroughput")
        public var warmThroughput: Amazon.DynamoDB.TableWarmThroughputDescription?
        @Named("GlobalSecondaryIndexes")
        public var globalSecondaryIndexes: [Amazon.DynamoDB.ReplicaGlobalSecondaryIndexDescription]?
        @Named("ReplicaInaccessibleDateTime")
        public var replicaInaccessibleDateTime: Double?
        @Named("ReplicaTableClassSummary")
        public var replicaTableClassSummary: Amazon.DynamoDB.TableClassSummary?
        @Named("GlobalTableSettingsReplicationMode")
        public var globalTableSettingsReplicationMode: Amazon.DynamoDB.ReplicaDescription.GlobalTableSettingsReplicationMode?

        public init(
            regionName: String? = nil,
            replicaStatus: Amazon.DynamoDB.ReplicaDescription.ReplicaStatus? = nil,
            replicaArn: String? = nil,
            replicaStatusDescription: String? = nil,
            replicaStatusPercentProgress: String? = nil,
            kmsMasterKeyId: String? = nil,
            provisionedThroughputOverride: Amazon.DynamoDB.ProvisionedThroughputOverride? = nil,
            onDemandThroughputOverride: Amazon.DynamoDB.OnDemandThroughputOverride? = nil,
            warmThroughput: Amazon.DynamoDB.TableWarmThroughputDescription? = nil,
            globalSecondaryIndexes: [Amazon.DynamoDB.ReplicaGlobalSecondaryIndexDescription]? = nil,
            replicaInaccessibleDateTime: Double? = nil,
            replicaTableClassSummary: Amazon.DynamoDB.TableClassSummary? = nil,
            globalTableSettingsReplicationMode: Amazon.DynamoDB.ReplicaDescription.GlobalTableSettingsReplicationMode? = nil
        ) {
            self.regionName = regionName
            self.replicaStatus = replicaStatus
            self.replicaArn = replicaArn
            self.replicaStatusDescription = replicaStatusDescription
            self.replicaStatusPercentProgress = replicaStatusPercentProgress
            self.kmsMasterKeyId = kmsMasterKeyId
            self.provisionedThroughputOverride = provisionedThroughputOverride
            self.onDemandThroughputOverride = onDemandThroughputOverride
            self.warmThroughput = warmThroughput
            self.globalSecondaryIndexes = globalSecondaryIndexes
            self.replicaInaccessibleDateTime = replicaInaccessibleDateTime
            self.replicaTableClassSummary = replicaTableClassSummary
            self.globalTableSettingsReplicationMode = globalTableSettingsReplicationMode
        }
    }
}

extension Amazon.DynamoDB.ReplicaDescription.ReplicaStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATING": .creating
            case "CREATION_FAILED": .creationFailed
            case "UPDATING": .updating
            case "DELETING": .deleting
            case "ACTIVE": .active
            case "REGION_DISABLED": .regionDisabled
            case "INACCESSIBLE_ENCRYPTION_CREDENTIALS": .inaccessibleEncryptionCredentials
            case "ARCHIVING": .archiving
            case "ARCHIVED": .archived
            case "REPLICATION_NOT_AUTHORIZED": .replicationNotAuthorized
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creating: "CREATING"
        case .creationFailed: "CREATION_FAILED"
        case .updating: "UPDATING"
        case .deleting: "DELETING"
        case .active: "ACTIVE"
        case .regionDisabled: "REGION_DISABLED"
        case .inaccessibleEncryptionCredentials: "INACCESSIBLE_ENCRYPTION_CREDENTIALS"
        case .archiving: "ARCHIVING"
        case .archived: "ARCHIVED"
        case .replicationNotAuthorized: "REPLICATION_NOT_AUTHORIZED"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.ReplicaDescription.GlobalTableSettingsReplicationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            case "ENABLED_WITH_OVERRIDES": .enabledWithOverrides
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .enabledWithOverrides: "ENABLED_WITH_OVERRIDES"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.ReplicaDescription {
    public enum ReplicaStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case creationFailed
        case updating
        case deleting
        case active
        case regionDisabled
        case inaccessibleEncryptionCredentials
        case archiving
        case archived
        case replicationNotAuthorized
        case other(String)
    }
}

extension Amazon.DynamoDB.ReplicaDescription {
    public enum GlobalTableSettingsReplicationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case enabledWithOverrides
        case other(String)
    }
}
