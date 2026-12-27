import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeContinuousBackupsOutput: Hashable, Sendable, JSON.Coded {
        @Named("ContinuousBackupsDescription")
        public var continuousBackupsDescription: Amazon.DynamoDB.ContinuousBackupsDescription?

        public init(continuousBackupsDescription: Amazon.DynamoDB.ContinuousBackupsDescription? = nil) {
            self.continuousBackupsDescription = continuousBackupsDescription
        }
    }
}
