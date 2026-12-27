import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContinuousBackupsDescription: Hashable, Sendable, JSON.Coded {
        @Named("ContinuousBackupsStatus")
        public var continuousBackupsStatus: Amazon.DynamoDB.ContinuousBackupsDescription.ContinuousBackupsStatus
        @Named("PointInTimeRecoveryDescription")
        public var pointInTimeRecoveryDescription: Amazon.DynamoDB.PointInTimeRecoveryDescription?

        public init(
            continuousBackupsStatus: Amazon.DynamoDB.ContinuousBackupsDescription.ContinuousBackupsStatus,
            pointInTimeRecoveryDescription: Amazon.DynamoDB.PointInTimeRecoveryDescription? = nil
        ) {
            self.continuousBackupsStatus = continuousBackupsStatus
            self.pointInTimeRecoveryDescription = pointInTimeRecoveryDescription
        }
    }
}

extension Amazon.DynamoDB.ContinuousBackupsDescription.ContinuousBackupsStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.ContinuousBackupsDescription {
    public enum ContinuousBackupsStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
