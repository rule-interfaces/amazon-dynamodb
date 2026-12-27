import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateContributorInsightsOutput: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String?
        @Named("IndexName")
        public var indexName: String?
        @Named("ContributorInsightsStatus")
        public var contributorInsightsStatus: Amazon.DynamoDB.UpdateContributorInsightsOutput.ContributorInsightsStatus?
        @Named("ContributorInsightsMode")
        public var contributorInsightsMode: Amazon.DynamoDB.UpdateContributorInsightsOutput.ContributorInsightsMode?

        public init(
            tableName: String? = nil,
            indexName: String? = nil,
            contributorInsightsStatus: Amazon.DynamoDB.UpdateContributorInsightsOutput.ContributorInsightsStatus? = nil,
            contributorInsightsMode: Amazon.DynamoDB.UpdateContributorInsightsOutput.ContributorInsightsMode? = nil
        ) {
            self.tableName = tableName
            self.indexName = indexName
            self.contributorInsightsStatus = contributorInsightsStatus
            self.contributorInsightsMode = contributorInsightsMode
        }
    }
}

extension Amazon.DynamoDB.UpdateContributorInsightsOutput.ContributorInsightsStatus {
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

extension Amazon.DynamoDB.UpdateContributorInsightsOutput.ContributorInsightsMode {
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

extension Amazon.DynamoDB.UpdateContributorInsightsOutput {
    public enum ContributorInsightsStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabling
        case enabled
        case disabling
        case disabled
        case failed
        case other(String)
    }
}

extension Amazon.DynamoDB.UpdateContributorInsightsOutput {
    public enum ContributorInsightsMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessedAndThrottledKeys
        case throttledKeys
        case other(String)
    }
}
