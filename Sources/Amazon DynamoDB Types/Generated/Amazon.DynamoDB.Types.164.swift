import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestoreSummary: Hashable, Sendable, JSON.Coded {
        @Named("RestoreDateTime")
        public var restoreDateTime: Double
        @Named("RestoreInProgress")
        public var restoreInProgress: Bool
        @Named("SourceBackupArn")
        public var sourceBackupArn: String?
        @Named("SourceTableArn")
        public var sourceTableArn: String?

        public init(restoreDateTime: Double, restoreInProgress: Bool, sourceBackupArn: String? = nil, sourceTableArn: String? = nil) {
            self.restoreDateTime = restoreDateTime
            self.restoreInProgress = restoreInProgress
            self.sourceBackupArn = sourceBackupArn
            self.sourceTableArn = sourceTableArn
        }
    }
}
