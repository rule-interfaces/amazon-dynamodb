import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KinesisDataStreamDestination: Hashable, Sendable, JSON.Coded {
        @Named("StreamArn")
        public var streamArn: String?
        @Named("DestinationStatus")
        public var destinationStatus: Amazon.DynamoDB.KinesisDataStreamDestination.DestinationStatus?
        @Named("DestinationStatusDescription")
        public var destinationStatusDescription: String?
        @Named("ApproximateCreationDateTimePrecision")
        public var approximateCreationDateTimePrecision: Amazon.DynamoDB.KinesisDataStreamDestination.ApproximateCreationDateTimePrecision?

        public init(
            streamArn: String? = nil,
            destinationStatus: Amazon.DynamoDB.KinesisDataStreamDestination.DestinationStatus? = nil,
            destinationStatusDescription: String? = nil,
            approximateCreationDateTimePrecision: Amazon.DynamoDB.KinesisDataStreamDestination.ApproximateCreationDateTimePrecision? = nil
        ) {
            self.streamArn = streamArn
            self.destinationStatus = destinationStatus
            self.destinationStatusDescription = destinationStatusDescription
            self.approximateCreationDateTimePrecision = approximateCreationDateTimePrecision
        }
    }
}

extension Amazon.DynamoDB.KinesisDataStreamDestination.DestinationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLING": .enabling
            case "ACTIVE": .active
            case "DISABLING": .disabling
            case "DISABLED": .disabled
            case "ENABLE_FAILED": .enableFailed
            case "UPDATING": .updating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabling: "ENABLING"
        case .active: "ACTIVE"
        case .disabling: "DISABLING"
        case .disabled: "DISABLED"
        case .enableFailed: "ENABLE_FAILED"
        case .updating: "UPDATING"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.KinesisDataStreamDestination.ApproximateCreationDateTimePrecision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MILLISECOND": .millisecond
            case "MICROSECOND": .microsecond
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .millisecond: "MILLISECOND"
        case .microsecond: "MICROSECOND"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.KinesisDataStreamDestination {
    public enum DestinationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabling
        case active
        case disabling
        case disabled
        case enableFailed
        case updating
        case other(String)
    }
}

extension Amazon.DynamoDB.KinesisDataStreamDestination {
    public enum ApproximateCreationDateTimePrecision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case millisecond
        case microsecond
        case other(String)
    }
}
