import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchStatementError: Hashable, Sendable, JSON.Coded {
        @Named("Code")
        public var code: Amazon.DynamoDB.BatchStatementError.Code?
        @Named("Message")
        public var message: String?
        @Named("Item")
        public var item: [String: Amazon.DynamoDB.AttributeValue]?

        public init(code: Amazon.DynamoDB.BatchStatementError.Code? = nil, message: String? = nil, item: [String: Amazon.DynamoDB.AttributeValue]? = nil) {
            self.code = code
            self.message = message
            self.item = item
        }
    }
}

extension Amazon.DynamoDB.BatchStatementError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ConditionalCheckFailed": .conditionalCheckFailed
            case "ItemCollectionSizeLimitExceeded": .itemCollectionSizeLimitExceeded
            case "RequestLimitExceeded": .requestLimitExceeded
            case "ValidationError": .validationError
            case "ProvisionedThroughputExceeded": .provisionedThroughputExceeded
            case "TransactionConflict": .transactionConflict
            case "ThrottlingError": .throttlingError
            case "InternalServerError": .internalServerError
            case "ResourceNotFound": .resourceNotFound
            case "AccessDenied": .accessDenied
            case "DuplicateItem": .duplicateItem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conditionalCheckFailed: "ConditionalCheckFailed"
        case .itemCollectionSizeLimitExceeded: "ItemCollectionSizeLimitExceeded"
        case .requestLimitExceeded: "RequestLimitExceeded"
        case .validationError: "ValidationError"
        case .provisionedThroughputExceeded: "ProvisionedThroughputExceeded"
        case .transactionConflict: "TransactionConflict"
        case .throttlingError: "ThrottlingError"
        case .internalServerError: "InternalServerError"
        case .resourceNotFound: "ResourceNotFound"
        case .accessDenied: "AccessDenied"
        case .duplicateItem: "DuplicateItem"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.BatchStatementError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conditionalCheckFailed
        case itemCollectionSizeLimitExceeded
        case requestLimitExceeded
        case validationError
        case provisionedThroughputExceeded
        case transactionConflict
        case throttlingError
        case internalServerError
        case resourceNotFound
        case accessDenied
        case duplicateItem
        case other(String)
    }
}
