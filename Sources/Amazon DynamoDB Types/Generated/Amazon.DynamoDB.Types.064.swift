import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTagsOfResourceOutput: Hashable, Sendable, JSON.Coded {
        @Named("Tags")
        public var tags: [Amazon.DynamoDB.Tag]?
        @Named("NextToken")
        public var nextToken: String?

        public init(tags: [Amazon.DynamoDB.Tag]? = nil, nextToken: String? = nil) {
            self.tags = tags
            self.nextToken = nextToken
        }
    }
}
