import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackupDescription: Hashable, Sendable, JSON.Coded {
        @Named("BackupDetails")
        public var backupDetails: Amazon.DynamoDB.BackupDetails?
        @Named("SourceTableDetails")
        public var sourceTableDetails: Amazon.DynamoDB.SourceTableDetails?
        @Named("SourceTableFeatureDetails")
        public var sourceTableFeatureDetails: Amazon.DynamoDB.SourceTableFeatureDetails?

        public init(
            backupDetails: Amazon.DynamoDB.BackupDetails? = nil,
            sourceTableDetails: Amazon.DynamoDB.SourceTableDetails? = nil,
            sourceTableFeatureDetails: Amazon.DynamoDB.SourceTableFeatureDetails? = nil
        ) {
            self.backupDetails = backupDetails
            self.sourceTableDetails = sourceTableDetails
            self.sourceTableFeatureDetails = sourceTableFeatureDetails
        }
    }
}
