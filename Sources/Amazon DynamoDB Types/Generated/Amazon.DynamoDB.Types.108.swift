import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackupDetails: Hashable, Sendable, JSON.Coded {
        @Named("BackupArn")
        public var backupArn: String
        @Named("BackupName")
        public var backupName: String
        @Named("BackupStatus")
        public var backupStatus: Amazon.DynamoDB.BackupDetails.BackupStatus
        @Named("BackupType")
        public var backupType: Amazon.DynamoDB.BackupDetails.BackupType
        @Named("BackupCreationDateTime")
        public var backupCreationDateTime: Double
        @Named("BackupSizeBytes")
        public var backupSizeBytes: Int64?
        @Named("BackupExpiryDateTime")
        public var backupExpiryDateTime: Double?

        public init(
            backupArn: String,
            backupName: String,
            backupStatus: Amazon.DynamoDB.BackupDetails.BackupStatus,
            backupType: Amazon.DynamoDB.BackupDetails.BackupType,
            backupCreationDateTime: Double,
            backupSizeBytes: Int64? = nil,
            backupExpiryDateTime: Double? = nil
        ) {
            self.backupArn = backupArn
            self.backupName = backupName
            self.backupStatus = backupStatus
            self.backupType = backupType
            self.backupCreationDateTime = backupCreationDateTime
            self.backupSizeBytes = backupSizeBytes
            self.backupExpiryDateTime = backupExpiryDateTime
        }
    }
}

extension Amazon.DynamoDB.BackupDetails.BackupStatus {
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

extension Amazon.DynamoDB.BackupDetails.BackupType {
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

extension Amazon.DynamoDB.BackupDetails {
    public enum BackupStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case deleted
        case available
        case other(String)
    }
}

extension Amazon.DynamoDB.BackupDetails {
    public enum BackupType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case system
        case awsBackup
        case other(String)
    }
}
