import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListExportsOutput: Hashable, Sendable, JSON.Coded {
        @Named("ExportSummaries")
        public var exportSummaries: [Amazon.DynamoDB.ExportSummary]?
        @Named("NextToken")
        public var nextToken: String?

        public init(exportSummaries: [Amazon.DynamoDB.ExportSummary]? = nil, nextToken: String? = nil) {
            self.exportSummaries = exportSummaries
            self.nextToken = nextToken
        }
    }
}
