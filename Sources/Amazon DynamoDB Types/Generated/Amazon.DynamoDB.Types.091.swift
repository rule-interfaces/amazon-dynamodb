import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateKinesisStreamingConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("ApproximateCreationDateTimePrecision")
        public var approximateCreationDateTimePrecision: Amazon.DynamoDB.UpdateKinesisStreamingConfiguration.ApproximateCreationDateTimePrecision?

        public init(approximateCreationDateTimePrecision: Amazon.DynamoDB.UpdateKinesisStreamingConfiguration.ApproximateCreationDateTimePrecision? = nil) {
            self.approximateCreationDateTimePrecision = approximateCreationDateTimePrecision
        }
    }
}

extension Amazon.DynamoDB.UpdateKinesisStreamingConfiguration.ApproximateCreationDateTimePrecision {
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

extension Amazon.DynamoDB.UpdateKinesisStreamingConfiguration {
    public enum ApproximateCreationDateTimePrecision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case millisecond
        case microsecond
        case other(String)
    }
}
