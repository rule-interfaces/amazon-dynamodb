import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateKinesisStreamingDestinationOutput: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String?
        @Named("StreamArn")
        public var streamArn: String?
        @Named("DestinationStatus")
        public var destinationStatus: Amazon.DynamoDB.UpdateKinesisStreamingDestinationOutput.DestinationStatus?
        @Named("UpdateKinesisStreamingConfiguration")
        public var updateKinesisStreamingConfiguration: Amazon.DynamoDB.UpdateKinesisStreamingConfiguration?

        public init(
            tableName: String? = nil,
            streamArn: String? = nil,
            destinationStatus: Amazon.DynamoDB.UpdateKinesisStreamingDestinationOutput.DestinationStatus? = nil,
            updateKinesisStreamingConfiguration: Amazon.DynamoDB.UpdateKinesisStreamingConfiguration? = nil
        ) {
            self.tableName = tableName
            self.streamArn = streamArn
            self.destinationStatus = destinationStatus
            self.updateKinesisStreamingConfiguration = updateKinesisStreamingConfiguration
        }
    }
}

extension Amazon.DynamoDB.UpdateKinesisStreamingDestinationOutput.DestinationStatus {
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

extension Amazon.DynamoDB.UpdateKinesisStreamingDestinationOutput {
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
