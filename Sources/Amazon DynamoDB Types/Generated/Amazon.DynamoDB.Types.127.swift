import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackupSummary: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String?
        @Named("TableId")
        public var tableId: String?
        @Named("TableArn")
        public var tableArn: String?
        @Named("BackupArn")
        public var backupArn: String?
        @Named("BackupName")
        public var backupName: String?
        @Named("BackupCreationDateTime")
        public var backupCreationDateTime: Double?
        @Named("BackupExpiryDateTime")
        public var backupExpiryDateTime: Double?
        @Named("BackupStatus")
        public var backupStatus: Amazon.DynamoDB.BackupSummary.BackupStatus?
        @Named("BackupType")
        public var backupType: Amazon.DynamoDB.BackupSummary.BackupType?
        @Named("BackupSizeBytes")
        public var backupSizeBytes: Int64?

        public init(
            tableName: String? = nil,
            tableId: String? = nil,
            tableArn: String? = nil,
            backupArn: String? = nil,
            backupName: String? = nil,
            backupCreationDateTime: Double? = nil,
            backupExpiryDateTime: Double? = nil,
            backupStatus: Amazon.DynamoDB.BackupSummary.BackupStatus? = nil,
            backupType: Amazon.DynamoDB.BackupSummary.BackupType? = nil,
            backupSizeBytes: Int64? = nil
        ) {
            self.tableName = tableName
            self.tableId = tableId
            self.tableArn = tableArn
            self.backupArn = backupArn
            self.backupName = backupName
            self.backupCreationDateTime = backupCreationDateTime
            self.backupExpiryDateTime = backupExpiryDateTime
            self.backupStatus = backupStatus
            self.backupType = backupType
            self.backupSizeBytes = backupSizeBytes
        }
    }
}

extension Amazon.DynamoDB.BackupSummary.BackupStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATING": .creating
            case "DELETED": .deleted
            case "AVAILABLE": .available
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creating: "CREATING"
        case .deleted: "DELETED"
        case .available: "AVAILABLE"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.BackupSummary.BackupType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "USER": .user
            case "SYSTEM": .system
            case "AWS_BACKUP": .awsBackup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "USER"
        case .system: "SYSTEM"
        case .awsBackup: "AWS_BACKUP"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.BackupSummary {
    public enum BackupStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case deleted
        case available
        case other(String)
    }
}

extension Amazon.DynamoDB.BackupSummary {
    public enum BackupType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case system
        case awsBackup
        case other(String)
    }
}
