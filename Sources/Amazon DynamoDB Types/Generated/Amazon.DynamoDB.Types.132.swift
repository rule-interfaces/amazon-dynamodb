import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportSummary: Hashable, Sendable, JSON.Coded {
        @Named("ImportArn")
        public var importArn: String?
        @Named("ImportStatus")
        public var importStatus: Amazon.DynamoDB.ImportSummary.ImportStatus?
        @Named("TableArn")
        public var tableArn: String?
        @Named("S3BucketSource")
        public var s3BucketSource: Amazon.DynamoDB.S3BucketSource?
        @Named("CloudWatchLogGroupArn")
        public var cloudWatchLogGroupArn: String?
        @Named("InputFormat")
        public var inputFormat: Amazon.DynamoDB.ImportSummary.InputFormat?
        @Named("StartTime")
        public var startTime: Double?
        @Named("EndTime")
        public var endTime: Double?

        public init(
            importArn: String? = nil,
            importStatus: Amazon.DynamoDB.ImportSummary.ImportStatus? = nil,
            tableArn: String? = nil,
            s3BucketSource: Amazon.DynamoDB.S3BucketSource? = nil,
            cloudWatchLogGroupArn: String? = nil,
            inputFormat: Amazon.DynamoDB.ImportSummary.InputFormat? = nil,
            startTime: Double? = nil,
            endTime: Double? = nil
        ) {
            self.importArn = importArn
            self.importStatus = importStatus
            self.tableArn = tableArn
            self.s3BucketSource = s3BucketSource
            self.cloudWatchLogGroupArn = cloudWatchLogGroupArn
            self.inputFormat = inputFormat
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}

extension Amazon.DynamoDB.ImportSummary.ImportStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_PROGRESS": .inProgress
            case "COMPLETED": .completed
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
        case .cancelling: "CANCELLING"
        case .cancelled: "CANCELLED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.ImportSummary.InputFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DYNAMODB_JSON": .dynamodbJson
            case "ION": .ion
            case "CSV": .csv
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dynamodbJson: "DYNAMODB_JSON"
        case .ion: "ION"
        case .csv: "CSV"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.ImportSummary {
    public enum ImportStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case cancelling
        case cancelled
        case failed
        case other(String)
    }
}

extension Amazon.DynamoDB.ImportSummary {
    public enum InputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dynamodbJson
        case ion
        case csv
        case other(String)
    }
}
