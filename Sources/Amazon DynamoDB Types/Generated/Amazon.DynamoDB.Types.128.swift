import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkOperationSummary: Hashable, Sendable, JSON.Coded {
        @Named("BulkOperationArn")
        public var bulkOperationArn: String
        @Named("BulkOperationStatus")
        public var bulkOperationStatus: Amazon.DynamoDB.BulkOperationSummary.BulkOperationStatus
        @Named("StartTime")
        public var startTime: Double
        @Named("EndTime")
        public var endTime: Double?

        public init(bulkOperationArn: String, bulkOperationStatus: Amazon.DynamoDB.BulkOperationSummary.BulkOperationStatus, startTime: Double, endTime: Double? = nil) {
            self.bulkOperationArn = bulkOperationArn
            self.bulkOperationStatus = bulkOperationStatus
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}

extension Amazon.DynamoDB.BulkOperationSummary.BulkOperationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_PROGRESS": .inProgress
            case "COMPLETED": .completed
            case "COMPLETED_WITH_ERRORS": .completedWithErrors
            case "CANCELLING": .cancelling
            case "CANCELLED": .cancelled
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "IN_PROGRESS"
        case .completed: "COMPLETED"
        case .completedWithErrors: "COMPLETED_WITH_ERRORS"
        case .cancelling: "CANCELLING"
        case .cancelled: "CANCELLED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.BulkOperationSummary {
    public enum BulkOperationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case completedWithErrors
        case cancelling
        case cancelled
        case failed
        case other(String)
    }
}
