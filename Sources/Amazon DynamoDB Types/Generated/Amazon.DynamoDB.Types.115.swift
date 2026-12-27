import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkOperationDescription: Hashable, Sendable, JSON.Coded {
        @Named("BulkOperationArn")
        public var bulkOperationArn: String?
        @Named("BulkOperationStatus")
        public var bulkOperationStatus: Amazon.DynamoDB.BulkOperationDescription.BulkOperationStatus?
        @Named("TableDetails")
        public var tableDetails: [Amazon.DynamoDB.BulkOperationTableDetail]?
        @Named("ClientToken")
        public var clientToken: String?
        @Named("InputS3Configuration")
        public var inputS3Configuration: Amazon.DynamoDB.InputS3Configuration?
        @Named("OutputS3Configuration")
        public var outputS3Configuration: Amazon.DynamoDB.OutputS3Configuration?
        @Named("StartTime")
        public var startTime: Double?
        @Named("EndTime")
        public var endTime: Double?
        @Named("ProcessedItemCount")
        public var processedItemCount: Int64?
        @Named("ProcessedInputBytes")
        public var processedInputBytes: Int64?
        @Named("TotalInputBytes")
        public var totalInputBytes: Int64?
        @Named("BulkOperationUsage")
        public var bulkOperationUsage: [Amazon.DynamoDB.BulkOperationUsage]?
        @Named("FailedItemCount")
        public var failedItemCount: Int64?
        @Named("FailureCode")
        public var failureCode: String?
        @Named("FailureMessage")
        public var failureMessage: String?
        @Named("MaxWriteRequestUnits")
        public var maxWriteRequestUnits: Int64?
        @Named("PerformanceTier")
        public var performanceTier: Amazon.DynamoDB.BulkOperationDescription.PerformanceTier?

        public init(
            bulkOperationArn: String? = nil,
            bulkOperationStatus: Amazon.DynamoDB.BulkOperationDescription.BulkOperationStatus? = nil,
            tableDetails: [Amazon.DynamoDB.BulkOperationTableDetail]? = nil,
            clientToken: String? = nil,
            inputS3Configuration: Amazon.DynamoDB.InputS3Configuration? = nil,
            outputS3Configuration: Amazon.DynamoDB.OutputS3Configuration? = nil,
            startTime: Double? = nil,
            endTime: Double? = nil,
            processedItemCount: Int64? = nil,
            processedInputBytes: Int64? = nil,
            totalInputBytes: Int64? = nil,
            bulkOperationUsage: [Amazon.DynamoDB.BulkOperationUsage]? = nil,
            failedItemCount: Int64? = nil,
            failureCode: String? = nil,
            failureMessage: String? = nil,
            maxWriteRequestUnits: Int64? = nil,
            performanceTier: Amazon.DynamoDB.BulkOperationDescription.PerformanceTier? = nil
        ) {
            self.bulkOperationArn = bulkOperationArn
            self.bulkOperationStatus = bulkOperationStatus
            self.tableDetails = tableDetails
            self.clientToken = clientToken
            self.inputS3Configuration = inputS3Configuration
            self.outputS3Configuration = outputS3Configuration
            self.startTime = startTime
            self.endTime = endTime
            self.processedItemCount = processedItemCount
            self.processedInputBytes = processedInputBytes
            self.totalInputBytes = totalInputBytes
            self.bulkOperationUsage = bulkOperationUsage
            self.failedItemCount = failedItemCount
            self.failureCode = failureCode
            self.failureMessage = failureMessage
            self.maxWriteRequestUnits = maxWriteRequestUnits
            self.performanceTier = performanceTier
        }
    }
}

extension Amazon.DynamoDB.BulkOperationDescription.BulkOperationStatus {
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

extension Amazon.DynamoDB.BulkOperationDescription.PerformanceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "ACCELERATED": .accelerated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .accelerated: "ACCELERATED"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.BulkOperationDescription {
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

extension Amazon.DynamoDB.BulkOperationDescription {
    public enum PerformanceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case accelerated
        case other(String)
    }
}
