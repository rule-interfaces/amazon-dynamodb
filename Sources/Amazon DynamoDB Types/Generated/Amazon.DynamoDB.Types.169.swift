import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorIndexDescription: Hashable, Sendable, JSON.Coded {
        @Named("IndexName")
        public var indexName: String?
        @Named("SearchSchema")
        public var searchSchema: [Amazon.DynamoDB.SearchSchemaElement]?
        @Named("Projection")
        public var projection: Amazon.DynamoDB.Projection?
        @Named("VectorAttribute")
        public var vectorAttribute: Amazon.DynamoDB.VectorAttributeDefinition?
        @Named("Dimensions")
        public var dimensions: Int64?
        @Named("DistanceFunction")
        public var distanceFunction: Amazon.DynamoDB.VectorIndexDescription.DistanceFunction?
        @Named("IndexStatus")
        public var indexStatus: Amazon.DynamoDB.VectorIndexDescription.IndexStatus?
        @Named("Backfilling")
        public var backfilling: Bool?
        @Named("IndexSizeBytes")
        public var indexSizeBytes: Int64?
        @Named("ItemCount")
        public var itemCount: Int64?
        @Named("IndexArn")
        public var indexArn: String?

        public init(
            indexName: String? = nil,
            searchSchema: [Amazon.DynamoDB.SearchSchemaElement]? = nil,
            projection: Amazon.DynamoDB.Projection? = nil,
            vectorAttribute: Amazon.DynamoDB.VectorAttributeDefinition? = nil,
            dimensions: Int64? = nil,
            distanceFunction: Amazon.DynamoDB.VectorIndexDescription.DistanceFunction? = nil,
            indexStatus: Amazon.DynamoDB.VectorIndexDescription.IndexStatus? = nil,
            backfilling: Bool? = nil,
            indexSizeBytes: Int64? = nil,
            itemCount: Int64? = nil,
            indexArn: String? = nil
        ) {
            self.indexName = indexName
            self.searchSchema = searchSchema
            self.projection = projection
            self.vectorAttribute = vectorAttribute
            self.dimensions = dimensions
            self.distanceFunction = distanceFunction
            self.indexStatus = indexStatus
            self.backfilling = backfilling
            self.indexSizeBytes = indexSizeBytes
            self.itemCount = itemCount
            self.indexArn = indexArn
        }
    }
}

extension Amazon.DynamoDB.VectorIndexDescription.DistanceFunction {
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

extension Amazon.DynamoDB.VectorIndexDescription.IndexStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATING": .creating
            case "UPDATING": .updating
            case "DELETING": .deleting
            case "ACTIVE": .active
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creating: "CREATING"
        case .updating: "UPDATING"
        case .deleting: "DELETING"
        case .active: "ACTIVE"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.VectorIndexDescription {
    public enum DistanceFunction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cosine
        case dotProduct
        case euclidean
        case other(String)
    }
}

extension Amazon.DynamoDB.VectorIndexDescription {
    public enum IndexStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case updating
        case deleting
        case active
        case other(String)
    }
}
