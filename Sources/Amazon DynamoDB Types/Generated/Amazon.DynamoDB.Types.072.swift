import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchVectorsOutput: Hashable, Sendable, JSON.Coded {
        @Named("ConsumedCapacity")
        public var consumedCapacity: Amazon.DynamoDB.VectorCapacity?
        @Named("SearchResults")
        public var searchResults: [Amazon.DynamoDB.SearchResultItem]?

        public init(consumedCapacity: Amazon.DynamoDB.VectorCapacity? = nil, searchResults: [Amazon.DynamoDB.SearchResultItem]? = nil) {
            self.consumedCapacity = consumedCapacity
            self.searchResults = searchResults
        }
    }
}
