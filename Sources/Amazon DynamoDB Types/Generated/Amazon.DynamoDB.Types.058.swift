import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBulkOperationsOutput: Hashable, Sendable, JSON.Coded {
        @Named("BulkOperationsSummaryList")
        public var bulkOperationsSummaryList: [Amazon.DynamoDB.BulkOperationSummary]?
        @Named("NextToken")
        public var nextToken: String?

        public init(bulkOperationsSummaryList: [Amazon.DynamoDB.BulkOperationSummary]? = nil, nextToken: String? = nil) {
            self.bulkOperationsSummaryList = bulkOperationsSummaryList
            self.nextToken = nextToken
        }
    }
}
