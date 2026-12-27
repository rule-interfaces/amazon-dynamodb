import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelBulkOperationOutput: Hashable, Sendable, JSON.Coded {
        @Named("BulkOperationArn")
        public var bulkOperationArn: String
        @Named("BulkOperationStatus")
        public var bulkOperationStatus: Amazon.DynamoDB.CancelBulkOperationOutput.BulkOperationStatus

        public init(bulkOperationArn: String, bulkOperationStatus: Amazon.DynamoDB.CancelBulkOperationOutput.BulkOperationStatus) {
            self.bulkOperationArn = bulkOperationArn
            self.bulkOperationStatus = bulkOperationStatus
        }
    }
}

extension Amazon.DynamoDB.CancelBulkOperationOutput.BulkOperationStatus {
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

extension Amazon.DynamoDB.CancelBulkOperationOutput {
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
