import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicaAutoScalingDescription: Hashable, Sendable, JSON.Coded {
        @Named("RegionName")
        public var regionName: String?
        @Named("GlobalSecondaryIndexes")
        public var globalSecondaryIndexes: [Amazon.DynamoDB.ReplicaGlobalSecondaryIndexAutoScalingDescription]?
        @Named("ReplicaProvisionedReadCapacityAutoScalingSettings")
        public var replicaProvisionedReadCapacityAutoScalingSettings: Amazon.DynamoDB.AutoScalingSettingsDescription?
        @Named("ReplicaProvisionedWriteCapacityAutoScalingSettings")
        public var replicaProvisionedWriteCapacityAutoScalingSettings: Amazon.DynamoDB.AutoScalingSettingsDescription?
        @Named("ReplicaStatus")
        public var replicaStatus: Amazon.DynamoDB.ReplicaAutoScalingDescription.ReplicaStatus?

        public init(
            regionName: String? = nil,
            globalSecondaryIndexes: [Amazon.DynamoDB.ReplicaGlobalSecondaryIndexAutoScalingDescription]? = nil,
            replicaProvisionedReadCapacityAutoScalingSettings: Amazon.DynamoDB.AutoScalingSettingsDescription? = nil,
            replicaProvisionedWriteCapacityAutoScalingSettings: Amazon.DynamoDB.AutoScalingSettingsDescription? = nil,
            replicaStatus: Amazon.DynamoDB.ReplicaAutoScalingDescription.ReplicaStatus? = nil
        ) {
            self.regionName = regionName
            self.globalSecondaryIndexes = globalSecondaryIndexes
            self.replicaProvisionedReadCapacityAutoScalingSettings = replicaProvisionedReadCapacityAutoScalingSettings
            self.replicaProvisionedWriteCapacityAutoScalingSettings = replicaProvisionedWriteCapacityAutoScalingSettings
            self.replicaStatus = replicaStatus
        }
    }
}

extension Amazon.DynamoDB.ReplicaAutoScalingDescription.ReplicaStatus {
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

extension Amazon.DynamoDB.ReplicaAutoScalingDescription {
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
