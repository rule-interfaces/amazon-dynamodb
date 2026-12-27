import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchSchemaElement: Hashable, Sendable, JSON.Coded {
        @Named("AttributeName")
        public var attributeName: String
        @Named("SearchSchemaElementType")
        public var searchSchemaElementType: Amazon.DynamoDB.SearchSchemaElement.SearchSchemaElementType

        public init(attributeName: String, searchSchemaElementType: Amazon.DynamoDB.SearchSchemaElement.SearchSchemaElementType) {
            self.attributeName = attributeName
            self.searchSchemaElementType = searchSchemaElementType
        }
    }
}

extension Amazon.DynamoDB.SearchSchemaElement.SearchSchemaElementType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HASH": .hash
            case "INLINE_FILTER": .inlineFilter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hash: "HASH"
        case .inlineFilter: "INLINE_FILTER"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.SearchSchemaElement {
    public enum SearchSchemaElementType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hash
        case inlineFilter
        case other(String)
    }
}
