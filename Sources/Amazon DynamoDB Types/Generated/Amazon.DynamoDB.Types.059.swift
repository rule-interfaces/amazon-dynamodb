import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListContributorInsightsOutput: Hashable, Sendable, JSON.Coded {
        @Named("ContributorInsightsSummaries")
        public var contributorInsightsSummaries: [Amazon.DynamoDB.ContributorInsightsSummary]?
        @Named("NextToken")
        public var nextToken: String?

        public init(contributorInsightsSummaries: [Amazon.DynamoDB.ContributorInsightsSummary]? = nil, nextToken: String? = nil) {
            self.contributorInsightsSummaries = contributorInsightsSummaries
            self.nextToken = nextToken
        }
    }
}
