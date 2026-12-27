import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalTableDescription: Hashable, Sendable, JSON.Coded {
        @Named("ReplicationGroup")
        public var replicationGroup: [Amazon.DynamoDB.ReplicaDescription]?
        @Named("GlobalTableArn")
        public var globalTableArn: String?
        @Named("CreationDateTime")
        public var creationDateTime: Double?
        @Named("GlobalTableStatus")
        public var globalTableStatus: Amazon.DynamoDB.GlobalTableDescription.GlobalTableStatus?
        @Named("GlobalTableName")
        public var globalTableName: String?

        public init(
            replicationGroup: [Amazon.DynamoDB.ReplicaDescription]? = nil,
            globalTableArn: String? = nil,
            creationDateTime: Double? = nil,
            globalTableStatus: Amazon.DynamoDB.GlobalTableDescription.GlobalTableStatus? = nil,
            globalTableName: String? = nil
        ) {
            self.replicationGroup = replicationGroup
            self.globalTableArn = globalTableArn
            self.creationDateTime = creationDateTime
            self.globalTableStatus = globalTableStatus
            self.globalTableName = globalTableName
        }
    }
}

extension Amazon.DynamoDB.GlobalTableDescription.GlobalTableStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATING": .creating
            case "ACTIVE": .active
            case "DELETING": .deleting
            case "UPDATING": .updating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creating: "CREATING"
        case .active: "ACTIVE"
        case .deleting: "DELETING"
        case .updating: "UPDATING"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.GlobalTableDescription {
    public enum GlobalTableStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case active
        case deleting
        case updating
        case other(String)
    }
}
