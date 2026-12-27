import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBackupsOutput: Hashable, Sendable, JSON.Coded {
        @Named("BackupSummaries")
        public var backupSummaries: [Amazon.DynamoDB.BackupSummary]?
        @Named("LastEvaluatedBackupArn")
        public var lastEvaluatedBackupArn: String?

        public init(backupSummaries: [Amazon.DynamoDB.BackupSummary]? = nil, lastEvaluatedBackupArn: String? = nil) {
            self.backupSummaries = backupSummaries
            self.lastEvaluatedBackupArn = lastEvaluatedBackupArn
        }
    }
}
