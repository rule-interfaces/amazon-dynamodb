import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicaSettingsDescription: Hashable, Sendable, JSON.Coded {
        @Named("RegionName")
        public var regionName: String
        @Named("ReplicaStatus")
        public var replicaStatus: Amazon.DynamoDB.ReplicaSettingsDescription.ReplicaStatus?
        @Named("ReplicaBillingModeSummary")
        public var replicaBillingModeSummary: Amazon.DynamoDB.BillingModeSummary?
        @Named("ReplicaProvisionedReadCapacityUnits")
        public var replicaProvisionedReadCapacityUnits: Int64?
        @Named("ReplicaProvisionedReadCapacityAutoScalingSettings")
        public var replicaProvisionedReadCapacityAutoScalingSettings: Amazon.DynamoDB.AutoScalingSettingsDescription?
        @Named("ReplicaProvisionedWriteCapacityUnits")
        public var replicaProvisionedWriteCapacityUnits: Int64?
        @Named("ReplicaProvisionedWriteCapacityAutoScalingSettings")
        public var replicaProvisionedWriteCapacityAutoScalingSettings: Amazon.DynamoDB.AutoScalingSettingsDescription?
        @Named("ReplicaGlobalSecondaryIndexSettings")
        public var replicaGlobalSecondaryIndexSettings: [Amazon.DynamoDB.ReplicaGlobalSecondaryIndexSettingsDescription]?
        @Named("ReplicaTableClassSummary")
        public var replicaTableClassSummary: Amazon.DynamoDB.TableClassSummary?

        public init(
            regionName: String,
            replicaStatus: Amazon.DynamoDB.ReplicaSettingsDescription.ReplicaStatus? = nil,
            replicaBillingModeSummary: Amazon.DynamoDB.BillingModeSummary? = nil,
            replicaProvisionedReadCapacityUnits: Int64? = nil,
            replicaProvisionedReadCapacityAutoScalingSettings: Amazon.DynamoDB.AutoScalingSettingsDescription? = nil,
            replicaProvisionedWriteCapacityUnits: Int64? = nil,
            replicaProvisionedWriteCapacityAutoScalingSettings: Amazon.DynamoDB.AutoScalingSettingsDescription? = nil,
            replicaGlobalSecondaryIndexSettings: [Amazon.DynamoDB.ReplicaGlobalSecondaryIndexSettingsDescription]? = nil,
            replicaTableClassSummary: Amazon.DynamoDB.TableClassSummary? = nil
        ) {
            self.regionName = regionName
            self.replicaStatus = replicaStatus
            self.replicaBillingModeSummary = replicaBillingModeSummary
            self.replicaProvisionedReadCapacityUnits = replicaProvisionedReadCapacityUnits
            self.replicaProvisionedReadCapacityAutoScalingSettings = replicaProvisionedReadCapacityAutoScalingSettings
            self.replicaProvisionedWriteCapacityUnits = replicaProvisionedWriteCapacityUnits
            self.replicaProvisionedWriteCapacityAutoScalingSettings = replicaProvisionedWriteCapacityAutoScalingSettings
            self.replicaGlobalSecondaryIndexSettings = replicaGlobalSecondaryIndexSettings
            self.replicaTableClassSummary = replicaTableClassSummary
        }
    }
}

extension Amazon.DynamoDB.ReplicaSettingsDescription.ReplicaStatus {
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

extension Amazon.DynamoDB.ReplicaSettingsDescription {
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
