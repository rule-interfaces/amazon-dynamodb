import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputS3Configuration: Hashable, Sendable, JSON.Coded {
        @Named("S3Bucket")
        public var s3Bucket: String
        @Named("InputFormat")
        public var inputFormat: Amazon.DynamoDB.InputS3Configuration.InputFormat
        @Named("S3BucketOwner")
        public var s3BucketOwner: String?
        @Named("S3KeyPrefix")
        public var s3KeyPrefix: String?
        @Named("InputCompressionType")
        public var inputCompressionType: Amazon.DynamoDB.InputS3Configuration.InputCompressionType?

        public init(
            s3Bucket: String,
            inputFormat: Amazon.DynamoDB.InputS3Configuration.InputFormat,
            s3BucketOwner: String? = nil,
            s3KeyPrefix: String? = nil,
            inputCompressionType: Amazon.DynamoDB.InputS3Configuration.InputCompressionType? = nil
        ) {
            self.s3Bucket = s3Bucket
            self.inputFormat = inputFormat
            self.s3BucketOwner = s3BucketOwner
            self.s3KeyPrefix = s3KeyPrefix
            self.inputCompressionType = inputCompressionType
        }
    }
}

extension Amazon.DynamoDB.InputS3Configuration.InputFormat {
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

extension Amazon.DynamoDB.InputS3Configuration.InputCompressionType {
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

extension Amazon.DynamoDB.InputS3Configuration {
    public enum InputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dynamodbJson
        case ion
        case other(String)
    }
}

extension Amazon.DynamoDB.InputS3Configuration {
    public enum InputCompressionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case zstd
        case none
        case other(String)
    }
}
