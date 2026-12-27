import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportDescription: Hashable, Sendable, JSON.Coded {
        @Named("ExportArn")
        public var exportArn: String?
        @Named("ExportStatus")
        public var exportStatus: Amazon.DynamoDB.ExportDescription.ExportStatus?
        @Named("StartTime")
        public var startTime: Double?
        @Named("EndTime")
        public var endTime: Double?
        @Named("ExportManifest")
        public var exportManifest: String?
        @Named("TableArn")
        public var tableArn: String?
        @Named("TableId")
        public var tableId: String?
        @Named("ExportTime")
        public var exportTime: Double?
        @Named("ClientToken")
        public var clientToken: String?
        @Named("S3Bucket")
        public var s3Bucket: String?
        @Named("S3BucketOwner")
        public var s3BucketOwner: String?
        @Named("S3Prefix")
        public var s3Prefix: String?
        @Named("S3SseAlgorithm")
        public var s3SseAlgorithm: Amazon.DynamoDB.ExportDescription.S3SseAlgorithm?
        @Named("S3SseKmsKeyId")
        public var s3SseKmsKeyId: String?
        @Named("FailureCode")
        public var failureCode: String?
        @Named("FailureMessage")
        public var failureMessage: String?
        @Named("ExportFormat")
        public var exportFormat: Amazon.DynamoDB.ExportDescription.ExportFormat?
        @Named("BilledSizeBytes")
        public var billedSizeBytes: Int64?
        @Named("ItemCount")
        public var itemCount: Int64?
        @Named("ExportType")
        public var exportType: Amazon.DynamoDB.ExportDescription.ExportType?
        @Named("IncrementalExportSpecification")
        public var incrementalExportSpecification: Amazon.DynamoDB.IncrementalExportSpecification?
        @Named("FilterSpecification")
        public var filterSpecification: Amazon.DynamoDB.FilterSpecification?

        public init(
            exportArn: String? = nil,
            exportStatus: Amazon.DynamoDB.ExportDescription.ExportStatus? = nil,
            startTime: Double? = nil,
            endTime: Double? = nil,
            exportManifest: String? = nil,
            tableArn: String? = nil,
            tableId: String? = nil,
            exportTime: Double? = nil,
            clientToken: String? = nil,
            s3Bucket: String? = nil,
            s3BucketOwner: String? = nil,
            s3Prefix: String? = nil,
            s3SseAlgorithm: Amazon.DynamoDB.ExportDescription.S3SseAlgorithm? = nil,
            s3SseKmsKeyId: String? = nil,
            failureCode: String? = nil,
            failureMessage: String? = nil,
            exportFormat: Amazon.DynamoDB.ExportDescription.ExportFormat? = nil,
            billedSizeBytes: Int64? = nil,
            itemCount: Int64? = nil,
            exportType: Amazon.DynamoDB.ExportDescription.ExportType? = nil,
            incrementalExportSpecification: Amazon.DynamoDB.IncrementalExportSpecification? = nil,
            filterSpecification: Amazon.DynamoDB.FilterSpecification? = nil
        ) {
            self.exportArn = exportArn
            self.exportStatus = exportStatus
            self.startTime = startTime
            self.endTime = endTime
            self.exportManifest = exportManifest
            self.tableArn = tableArn
            self.tableId = tableId
            self.exportTime = exportTime
            self.clientToken = clientToken
            self.s3Bucket = s3Bucket
            self.s3BucketOwner = s3BucketOwner
            self.s3Prefix = s3Prefix
            self.s3SseAlgorithm = s3SseAlgorithm
            self.s3SseKmsKeyId = s3SseKmsKeyId
            self.failureCode = failureCode
            self.failureMessage = failureMessage
            self.exportFormat = exportFormat
            self.billedSizeBytes = billedSizeBytes
            self.itemCount = itemCount
            self.exportType = exportType
            self.incrementalExportSpecification = incrementalExportSpecification
            self.filterSpecification = filterSpecification
        }
    }
}

extension Amazon.DynamoDB.ExportDescription.ExportStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_PROGRESS": .inProgress
            case "COMPLETED": .completed
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "IN_PROGRESS"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.ExportDescription.S3SseAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "KMS": .kms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .kms: "KMS"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.ExportDescription.ExportFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DYNAMODB_JSON": .dynamodbJson
            case "ION": .ion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dynamodbJson: "DYNAMODB_JSON"
        case .ion: "ION"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.ExportDescription.ExportType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FULL_EXPORT": .fullExport
            case "INCREMENTAL_EXPORT": .incrementalExport
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullExport: "FULL_EXPORT"
        case .incrementalExport: "INCREMENTAL_EXPORT"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.ExportDescription {
    public enum ExportStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case failed
        case other(String)
    }
}

extension Amazon.DynamoDB.ExportDescription {
    public enum S3SseAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case kms
        case other(String)
    }
}

extension Amazon.DynamoDB.ExportDescription {
    public enum ExportFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dynamodbJson
        case ion
        case other(String)
    }
}

extension Amazon.DynamoDB.ExportDescription {
    public enum ExportType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullExport
        case incrementalExport
        case other(String)
    }
}
