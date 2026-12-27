import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArchivalSummary: Hashable, Sendable, JSON.Coded {
        @Named("ArchivalDateTime")
        public var archivalDateTime: Double?
        @Named("ArchivalReason")
        public var archivalReason: String?
        @Named("ArchivalBackupArn")
        public var archivalBackupArn: String?

        public init(archivalDateTime: Double? = nil, archivalReason: String? = nil, archivalBackupArn: String? = nil) {
            self.archivalDateTime = archivalDateTime
            self.archivalReason = archivalReason
            self.archivalBackupArn = archivalBackupArn
        }
    }
}
