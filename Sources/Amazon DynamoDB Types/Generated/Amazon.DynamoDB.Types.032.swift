import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeContributorInsightsOutput: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String?
        @Named("IndexName")
        public var indexName: String?
        @Named("ContributorInsightsRuleList")
        public var contributorInsightsRuleList: [String]?
        @Named("ContributorInsightsStatus")
        public var contributorInsightsStatus: Amazon.DynamoDB.DescribeContributorInsightsOutput.ContributorInsightsStatus?
        @Named("LastUpdateDateTime")
        public var lastUpdateDateTime: Double?
        @Named("FailureException")
        public var failureException: Amazon.DynamoDB.FailureException?
        @Named("ContributorInsightsMode")
        public var contributorInsightsMode: Amazon.DynamoDB.DescribeContributorInsightsOutput.ContributorInsightsMode?

        public init(
            tableName: String? = nil,
            indexName: String? = nil,
            contributorInsightsRuleList: [String]? = nil,
            contributorInsightsStatus: Amazon.DynamoDB.DescribeContributorInsightsOutput.ContributorInsightsStatus? = nil,
            lastUpdateDateTime: Double? = nil,
            failureException: Amazon.DynamoDB.FailureException? = nil,
            contributorInsightsMode: Amazon.DynamoDB.DescribeContributorInsightsOutput.ContributorInsightsMode? = nil
        ) {
            self.tableName = tableName
            self.indexName = indexName
            self.contributorInsightsRuleList = contributorInsightsRuleList
            self.contributorInsightsStatus = contributorInsightsStatus
            self.lastUpdateDateTime = lastUpdateDateTime
            self.failureException = failureException
            self.contributorInsightsMode = contributorInsightsMode
        }
    }
}

extension Amazon.DynamoDB.DescribeContributorInsightsOutput.ContributorInsightsStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLING": .enabling
            case "ENABLED": .enabled
            case "DISABLING": .disabling
            case "DISABLED": .disabled
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabling: "ENABLING"
        case .enabled: "ENABLED"
        case .disabling: "DISABLING"
        case .disabled: "DISABLED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.DescribeContributorInsightsOutput.ContributorInsightsMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCESSED_AND_THROTTLED_KEYS": .accessedAndThrottledKeys
            case "THROTTLED_KEYS": .throttledKeys
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessedAndThrottledKeys: "ACCESSED_AND_THROTTLED_KEYS"
        case .throttledKeys: "THROTTLED_KEYS"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.DescribeContributorInsightsOutput {
    public enum ContributorInsightsStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabling
        case enabled
        case disabling
        case disabled
        case failed
        case other(String)
    }
}

extension Amazon.DynamoDB.DescribeContributorInsightsOutput {
    public enum ContributorInsightsMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessedAndThrottledKeys
        case throttledKeys
        case other(String)
    }
}
