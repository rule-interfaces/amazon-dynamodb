import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorIndexInfo: Hashable, Sendable, JSON.Coded {
        @Named("IndexName")
        public var indexName: String?
        @Named("VectorAttribute")
        public var vectorAttribute: Amazon.DynamoDB.VectorAttributeDefinition?
        @Named("SearchSchema")
        public var searchSchema: [Amazon.DynamoDB.SearchSchemaElement]?
        @Named("Projection")
        public var projection: Amazon.DynamoDB.Projection?
        @Named("Dimensions")
        public var dimensions: Int64?
        @Named("DistanceFunction")
        public var distanceFunction: Amazon.DynamoDB.VectorIndexInfo.DistanceFunction?

        public init(
            indexName: String? = nil,
            vectorAttribute: Amazon.DynamoDB.VectorAttributeDefinition? = nil,
            searchSchema: [Amazon.DynamoDB.SearchSchemaElement]? = nil,
            projection: Amazon.DynamoDB.Projection? = nil,
            dimensions: Int64? = nil,
            distanceFunction: Amazon.DynamoDB.VectorIndexInfo.DistanceFunction? = nil
        ) {
            self.indexName = indexName
            self.vectorAttribute = vectorAttribute
            self.searchSchema = searchSchema
            self.projection = projection
            self.dimensions = dimensions
            self.distanceFunction = distanceFunction
        }
    }
}

extension Amazon.DynamoDB.VectorIndexInfo.DistanceFunction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COSINE": .cosine
            case "DOT_PRODUCT": .dotProduct
            case "EUCLIDEAN": .euclidean
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cosine: "COSINE"
        case .dotProduct: "DOT_PRODUCT"
        case .euclidean: "EUCLIDEAN"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.VectorIndexInfo {
    public enum DistanceFunction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cosine
        case dotProduct
        case euclidean
        case other(String)
    }
}
