import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputS3Configuration: Hashable, Sendable, JSON.Coded {
        @Named("OutputType")
        public var outputType: [Amazon.DynamoDB.OutputS3Configuration.OutputType]
        @Named("S3BucketOwner")
        public var s3BucketOwner: String?
        @Named("S3Bucket")
        public var s3Bucket: String?
        @Named("S3KeyPrefix")
        public var s3KeyPrefix: String?
        @Named("S3SseAlgorithm")
        public var s3SseAlgorithm: Amazon.DynamoDB.OutputS3Configuration.S3SseAlgorithm?
        @Named("S3SseKmsKeyId")
        public var s3SseKmsKeyId: String?

        public init(
            outputType: [Amazon.DynamoDB.OutputS3Configuration.OutputType],
            s3BucketOwner: String? = nil,
            s3Bucket: String? = nil,
            s3KeyPrefix: String? = nil,
            s3SseAlgorithm: Amazon.DynamoDB.OutputS3Configuration.S3SseAlgorithm? = nil,
            s3SseKmsKeyId: String? = nil
        ) {
            self.outputType = outputType
            self.s3BucketOwner = s3BucketOwner
            self.s3Bucket = s3Bucket
            self.s3KeyPrefix = s3KeyPrefix
            self.s3SseAlgorithm = s3SseAlgorithm
            self.s3SseKmsKeyId = s3SseKmsKeyId
        }
    }
}

extension Amazon.DynamoDB.OutputS3Configuration.S3SseAlgorithm {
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

extension Amazon.DynamoDB.OutputS3Configuration.OutputType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ERROR": .error
            case "CONDITION_CHECK_FAILURE": .conditionCheckFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "ERROR"
        case .conditionCheckFailure: "CONDITION_CHECK_FAILURE"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.OutputS3Configuration {
    public enum S3SseAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case kms
        case other(String)
    }
}

extension Amazon.DynamoDB.OutputS3Configuration {
    public enum OutputType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case conditionCheckFailure
        case other(String)
    }
}
