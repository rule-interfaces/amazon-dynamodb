import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemCollectionMetrics: Hashable, Sendable, JSON.Coded {
        @Named("ItemCollectionKey")
        public var itemCollectionKey: [String: Amazon.DynamoDB.AttributeValue]?
        @Named("SizeEstimateRangeGB")
        public var sizeEstimateRangeGb: [Double]?

        public init(itemCollectionKey: [String: Amazon.DynamoDB.AttributeValue]? = nil, sizeEstimateRangeGb: [Double]? = nil) {
            self.itemCollectionKey = itemCollectionKey
            self.sizeEstimateRangeGb = sizeEstimateRangeGb
        }
    }
}
