import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicaGlobalSecondaryIndexAutoScalingDescription: Hashable, Sendable, JSON.Coded {
        @Named("IndexName")
        public var indexName: String?
        @Named("IndexStatus")
        public var indexStatus: Amazon.DynamoDB.ReplicaGlobalSecondaryIndexAutoScalingDescription.IndexStatus?
        @Named("ProvisionedReadCapacityAutoScalingSettings")
        public var provisionedReadCapacityAutoScalingSettings: Amazon.DynamoDB.AutoScalingSettingsDescription?
        @Named("ProvisionedWriteCapacityAutoScalingSettings")
        public var provisionedWriteCapacityAutoScalingSettings: Amazon.DynamoDB.AutoScalingSettingsDescription?

        public init(
            indexName: String? = nil,
            indexStatus: Amazon.DynamoDB.ReplicaGlobalSecondaryIndexAutoScalingDescription.IndexStatus? = nil,
            provisionedReadCapacityAutoScalingSettings: Amazon.DynamoDB.AutoScalingSettingsDescription? = nil,
            provisionedWriteCapacityAutoScalingSettings: Amazon.DynamoDB.AutoScalingSettingsDescription? = nil
        ) {
            self.indexName = indexName
            self.indexStatus = indexStatus
            self.provisionedReadCapacityAutoScalingSettings = provisionedReadCapacityAutoScalingSettings
            self.provisionedWriteCapacityAutoScalingSettings = provisionedWriteCapacityAutoScalingSettings
        }
    }
}

extension Amazon.DynamoDB.ReplicaGlobalSecondaryIndexAutoScalingDescription.IndexStatus {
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

extension Amazon.DynamoDB.ReplicaGlobalSecondaryIndexAutoScalingDescription {
    public enum IndexStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case updating
        case deleting
        case active
        case other(String)
    }
}
