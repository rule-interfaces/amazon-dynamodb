import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicaGlobalSecondaryIndexSettingsDescription: Hashable, Sendable, JSON.Coded {
        @Named("IndexName")
        public var indexName: String
        @Named("IndexStatus")
        public var indexStatus: Amazon.DynamoDB.ReplicaGlobalSecondaryIndexSettingsDescription.IndexStatus?
        @Named("ProvisionedReadCapacityUnits")
        public var provisionedReadCapacityUnits: Int64?
        @Named("ProvisionedReadCapacityAutoScalingSettings")
        public var provisionedReadCapacityAutoScalingSettings: Amazon.DynamoDB.AutoScalingSettingsDescription?
        @Named("ProvisionedWriteCapacityUnits")
        public var provisionedWriteCapacityUnits: Int64?
        @Named("ProvisionedWriteCapacityAutoScalingSettings")
        public var provisionedWriteCapacityAutoScalingSettings: Amazon.DynamoDB.AutoScalingSettingsDescription?

        public init(
            indexName: String,
            indexStatus: Amazon.DynamoDB.ReplicaGlobalSecondaryIndexSettingsDescription.IndexStatus? = nil,
            provisionedReadCapacityUnits: Int64? = nil,
            provisionedReadCapacityAutoScalingSettings: Amazon.DynamoDB.AutoScalingSettingsDescription? = nil,
            provisionedWriteCapacityUnits: Int64? = nil,
            provisionedWriteCapacityAutoScalingSettings: Amazon.DynamoDB.AutoScalingSettingsDescription? = nil
        ) {
            self.indexName = indexName
            self.indexStatus = indexStatus
            self.provisionedReadCapacityUnits = provisionedReadCapacityUnits
            self.provisionedReadCapacityAutoScalingSettings = provisionedReadCapacityAutoScalingSettings
            self.provisionedWriteCapacityUnits = provisionedWriteCapacityUnits
            self.provisionedWriteCapacityAutoScalingSettings = provisionedWriteCapacityAutoScalingSettings
        }
    }
}

extension Amazon.DynamoDB.ReplicaGlobalSecondaryIndexSettingsDescription.IndexStatus {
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

extension Amazon.DynamoDB.ReplicaGlobalSecondaryIndexSettingsDescription {
    public enum IndexStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case updating
        case deleting
        case active
        case other(String)
    }
}
