import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportTableDescription: Hashable, Sendable, JSON.Coded {
        @Named("ImportArn")
        public var importArn: String?
        @Named("ImportStatus")
        public var importStatus: Amazon.DynamoDB.ImportTableDescription.ImportStatus?
        @Named("TableArn")
        public var tableArn: String?
        @Named("TableId")
        public var tableId: String?
        @Named("ClientToken")
        public var clientToken: String?
        @Named("S3BucketSource")
        public var s3BucketSource: Amazon.DynamoDB.S3BucketSource?
        @Named("ErrorCount")
        public var errorCount: Int64?
        @Named("CloudWatchLogGroupArn")
        public var cloudWatchLogGroupArn: String?
        @Named("InputFormat")
        public var inputFormat: Amazon.DynamoDB.ImportTableDescription.InputFormat?
        @Named("InputFormatOptions")
        public var inputFormatOptions: Amazon.DynamoDB.InputFormatOptions?
        @Named("InputCompressionType")
        public var inputCompressionType: Amazon.DynamoDB.ImportTableDescription.InputCompressionType?
        @Named("TableCreationParameters")
        public var tableCreationParameters: Amazon.DynamoDB.TableCreationParameters?
        @Named("StartTime")
        public var startTime: Double?
        @Named("EndTime")
        public var endTime: Double?
        @Named("ProcessedSizeBytes")
        public var processedSizeBytes: Int64?
        @Named("ProcessedItemCount")
        public var processedItemCount: Int64?
        @Named("ImportedItemCount")
        public var importedItemCount: Int64?
        @Named("FailureCode")
        public var failureCode: String?
        @Named("FailureMessage")
        public var failureMessage: String?

        public init(
            importArn: String? = nil,
            importStatus: Amazon.DynamoDB.ImportTableDescription.ImportStatus? = nil,
            tableArn: String? = nil,
            tableId: String? = nil,
            clientToken: String? = nil,
            s3BucketSource: Amazon.DynamoDB.S3BucketSource? = nil,
            errorCount: Int64? = nil,
            cloudWatchLogGroupArn: String? = nil,
            inputFormat: Amazon.DynamoDB.ImportTableDescription.InputFormat? = nil,
            inputFormatOptions: Amazon.DynamoDB.InputFormatOptions? = nil,
            inputCompressionType: Amazon.DynamoDB.ImportTableDescription.InputCompressionType? = nil,
            tableCreationParameters: Amazon.DynamoDB.TableCreationParameters? = nil,
            startTime: Double? = nil,
            endTime: Double? = nil,
            processedSizeBytes: Int64? = nil,
            processedItemCount: Int64? = nil,
            importedItemCount: Int64? = nil,
            failureCode: String? = nil,
            failureMessage: String? = nil
        ) {
            self.importArn = importArn
            self.importStatus = importStatus
            self.tableArn = tableArn
            self.tableId = tableId
            self.clientToken = clientToken
            self.s3BucketSource = s3BucketSource
            self.errorCount = errorCount
            self.cloudWatchLogGroupArn = cloudWatchLogGroupArn
            self.inputFormat = inputFormat
            self.inputFormatOptions = inputFormatOptions
            self.inputCompressionType = inputCompressionType
            self.tableCreationParameters = tableCreationParameters
            self.startTime = startTime
            self.endTime = endTime
            self.processedSizeBytes = processedSizeBytes
            self.processedItemCount = processedItemCount
            self.importedItemCount = importedItemCount
            self.failureCode = failureCode
            self.failureMessage = failureMessage
        }
    }
}

extension Amazon.DynamoDB.ImportTableDescription.ImportStatus {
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

extension Amazon.DynamoDB.ImportTableDescription.InputFormat {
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

extension Amazon.DynamoDB.ImportTableDescription.InputCompressionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GZIP": .gzip
            case "ZSTD": .zstd
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "GZIP"
        case .zstd: "ZSTD"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.ImportTableDescription {
    public enum ImportStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case cancelling
        case cancelled
        case failed
        case other(String)
    }
}

extension Amazon.DynamoDB.ImportTableDescription {
    public enum InputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dynamodbJson
        case ion
        case csv
        case other(String)
    }
}

extension Amazon.DynamoDB.ImportTableDescription {
    public enum InputCompressionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case zstd
        case none
        case other(String)
    }
}
