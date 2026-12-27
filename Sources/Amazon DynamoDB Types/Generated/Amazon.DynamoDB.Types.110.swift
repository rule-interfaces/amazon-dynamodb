import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projection: Hashable, Sendable, JSON.Coded {
        @Named("ProjectionType")
        public var projectionType: Amazon.DynamoDB.Projection.ProjectionType?
        @Named("NonKeyAttributes")
        public var nonKeyAttributes: [String]?

        public init(projectionType: Amazon.DynamoDB.Projection.ProjectionType? = nil, nonKeyAttributes: [String]? = nil) {
            self.projectionType = projectionType
            self.nonKeyAttributes = nonKeyAttributes
        }
    }
}

extension Amazon.DynamoDB.Projection.ProjectionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "KEYS_ONLY": .keysOnly
            case "INCLUDE": .include
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .keysOnly: "KEYS_ONLY"
        case .include: "INCLUDE"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.Projection {
    public enum ProjectionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case keysOnly
        case include
        case other(String)
    }
}
