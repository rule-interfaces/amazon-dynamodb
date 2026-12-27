import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeBackupOutput: Hashable, Sendable, JSON.Coded {
        @Named("BackupDescription")
        public var backupDescription: Amazon.DynamoDB.BackupDescription?

        public init(backupDescription: Amazon.DynamoDB.BackupDescription? = nil) {
            self.backupDescription = backupDescription
        }
    }
}
