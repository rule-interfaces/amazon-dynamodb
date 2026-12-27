import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingModeSummary: Hashable, Sendable, JSON.Coded {
        @Named("BillingMode")
        public var billingMode: Amazon.DynamoDB.BillingModeSummary.BillingMode?
        @Named("LastUpdateToPayPerRequestDateTime")
        public var lastUpdateToPayPerRequestDateTime: Double?

        public init(billingMode: Amazon.DynamoDB.BillingModeSummary.BillingMode? = nil, lastUpdateToPayPerRequestDateTime: Double? = nil) {
            self.billingMode = billingMode
            self.lastUpdateToPayPerRequestDateTime = lastUpdateToPayPerRequestDateTime
        }
    }
}

extension Amazon.DynamoDB.BillingModeSummary.BillingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROVISIONED": .provisioned
            case "PAY_PER_REQUEST": .payPerRequest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .provisioned: "PROVISIONED"
        case .payPerRequest: "PAY_PER_REQUEST"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.BillingModeSummary {
    public enum BillingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioned
        case payPerRequest
        case other(String)
    }
}
