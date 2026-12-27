import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableAutoScalingDescription: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String?
        @Named("TableStatus")
        public var tableStatus: Amazon.DynamoDB.TableAutoScalingDescription.TableStatus?
        @Named("Replicas")
        public var replicas: [Amazon.DynamoDB.ReplicaAutoScalingDescription]?

        public init(tableName: String? = nil, tableStatus: Amazon.DynamoDB.TableAutoScalingDescription.TableStatus? = nil, replicas: [Amazon.DynamoDB.ReplicaAutoScalingDescription]? = nil) {
            self.tableName = tableName
            self.tableStatus = tableStatus
            self.replicas = replicas
        }
    }
}

extension Amazon.DynamoDB.TableAutoScalingDescription.TableStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATING": .creating
            case "UPDATING": .updating
            case "DELETING": .deleting
            case "ACTIVE": .active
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
        case .updating: "UPDATING"
        case .deleting: "DELETING"
        case .active: "ACTIVE"
        case .inaccessibleEncryptionCredentials: "INACCESSIBLE_ENCRYPTION_CREDENTIALS"
        case .archiving: "ARCHIVING"
        case .archived: "ARCHIVED"
        case .replicationNotAuthorized: "REPLICATION_NOT_AUTHORIZED"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.TableAutoScalingDescription {
    public enum TableStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case updating
        case deleting
        case active
        case inaccessibleEncryptionCredentials
        case archiving
        case archived
        case replicationNotAuthorized
        case other(String)
    }
}
