import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListImportsOutput: Hashable, Sendable, JSON.Coded {
        @Named("ImportSummaryList")
        public var importSummaryList: [Amazon.DynamoDB.ImportSummary]?
        @Named("NextToken")
        public var nextToken: String?

        public init(importSummaryList: [Amazon.DynamoDB.ImportSummary]? = nil, nextToken: String? = nil) {
            self.importSummaryList = importSummaryList
            self.nextToken = nextToken
        }
    }
}
