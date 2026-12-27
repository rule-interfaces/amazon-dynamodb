import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicaSettingsUpdate: Hashable, Sendable, JSON.Coded {
        @Named("RegionName")
        public var regionName: String
        @Named("ReplicaProvisionedReadCapacityUnits")
        public var replicaProvisionedReadCapacityUnits: Int64?
        @Named("ReplicaProvisionedReadCapacityAutoScalingSettingsUpdate")
        public var replicaProvisionedReadCapacityAutoScalingSettingsUpdate: Amazon.DynamoDB.AutoScalingSettingsUpdate?
        @Named("ReplicaGlobalSecondaryIndexSettingsUpdate")
        public var replicaGlobalSecondaryIndexSettingsUpdate: [Amazon.DynamoDB.ReplicaGlobalSecondaryIndexSettingsUpdate]?
        @Named("ReplicaTableClass")
        public var replicaTableClass: Amazon.DynamoDB.ReplicaSettingsUpdate.ReplicaTableClass?

        public init(
            regionName: String,
            replicaProvisionedReadCapacityUnits: Int64? = nil,
            replicaProvisionedReadCapacityAutoScalingSettingsUpdate: Amazon.DynamoDB.AutoScalingSettingsUpdate? = nil,
            replicaGlobalSecondaryIndexSettingsUpdate: [Amazon.DynamoDB.ReplicaGlobalSecondaryIndexSettingsUpdate]? = nil,
            replicaTableClass: Amazon.DynamoDB.ReplicaSettingsUpdate.ReplicaTableClass? = nil
        ) {
            self.regionName = regionName
            self.replicaProvisionedReadCapacityUnits = replicaProvisionedReadCapacityUnits
            self.replicaProvisionedReadCapacityAutoScalingSettingsUpdate = replicaProvisionedReadCapacityAutoScalingSettingsUpdate
            self.replicaGlobalSecondaryIndexSettingsUpdate = replicaGlobalSecondaryIndexSettingsUpdate
            self.replicaTableClass = replicaTableClass
        }
    }
}

extension Amazon.DynamoDB.ReplicaSettingsUpdate.ReplicaTableClass {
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

extension Amazon.DynamoDB.ReplicaSettingsUpdate {
    public enum ReplicaTableClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case standardInfrequentAccess
        case other(String)
    }
}
