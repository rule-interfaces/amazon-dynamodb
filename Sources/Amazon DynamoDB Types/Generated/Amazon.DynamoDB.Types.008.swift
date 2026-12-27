import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBackupOutput: Hashable, Sendable, JSON.Coded {
        @Named("BackupDetails")
        public var backupDetails: Amazon.DynamoDB.BackupDetails?

        public init(backupDetails: Amazon.DynamoDB.BackupDetails? = nil) {
            self.backupDetails = backupDetails
        }
    }
}
