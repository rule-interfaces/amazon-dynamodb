import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpectedAttributeValue: Hashable, Sendable, JSON.Coded {
        @Named("Value")
        public var value: Amazon.DynamoDB.AttributeValue?
        @Named("Exists")
        public var exists: Bool?
        @Named("ComparisonOperator")
        public var comparisonOperator: Amazon.DynamoDB.ExpectedAttributeValue.ComparisonOperator?
        @Named("AttributeValueList")
        public var attributeValueList: [Amazon.DynamoDB.AttributeValue]?

        public init(
            value: Amazon.DynamoDB.AttributeValue? = nil,
            exists: Bool? = nil,
            comparisonOperator: Amazon.DynamoDB.ExpectedAttributeValue.ComparisonOperator? = nil,
            attributeValueList: [Amazon.DynamoDB.AttributeValue]? = nil
        ) {
            self.value = value
            self.exists = exists
            self.comparisonOperator = comparisonOperator
            self.attributeValueList = attributeValueList
        }
    }
}

extension Amazon.DynamoDB.ExpectedAttributeValue.ComparisonOperator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EQ": .eq
            case "NE": .ne
            case "IN": .`in`
            case "LE": .le
            case "LT": .lt
            case "GE": .ge
            case "GT": .gt
            case "BETWEEN": .between
            case "NOT_NULL": .notNull
            case "NULL": .null
            case "CONTAINS": .contains
            case "NOT_CONTAINS": .notContains
            case "BEGINS_WITH": .beginsWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "EQ"
        case .ne: "NE"
        case .`in`: "IN"
        case .le: "LE"
        case .lt: "LT"
        case .ge: "GE"
        case .gt: "GT"
        case .between: "BETWEEN"
        case .notNull: "NOT_NULL"
        case .null: "NULL"
        case .contains: "CONTAINS"
        case .notContains: "NOT_CONTAINS"
        case .beginsWith: "BEGINS_WITH"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.ExpectedAttributeValue {
    public enum ComparisonOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ne
        case `in`
        case le
        case lt
        case ge
        case gt
        case between
        case notNull
        case null
        case contains
        case notContains
        case beginsWith
        case other(String)
    }
}
