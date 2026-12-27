import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeToLiveDescription: Hashable, Sendable, JSON.Coded {
        @Named("TimeToLiveStatus")
        public var timeToLiveStatus: Amazon.DynamoDB.TimeToLiveDescription.TimeToLiveStatus?
        @Named("AttributeName")
        public var attributeName: String?

        public init(timeToLiveStatus: Amazon.DynamoDB.TimeToLiveDescription.TimeToLiveStatus? = nil, attributeName: String? = nil) {
            self.timeToLiveStatus = timeToLiveStatus
            self.attributeName = attributeName
        }
    }
}

extension Amazon.DynamoDB.TimeToLiveDescription.TimeToLiveStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLING": .enabling
            case "DISABLING": .disabling
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabling: "ENABLING"
        case .disabling: "DISABLING"
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.TimeToLiveDescription {
    public enum TimeToLiveStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabling
        case disabling
        case enabled
        case disabled
        case other(String)
    }
}
