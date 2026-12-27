import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct S3BucketSource: Hashable, Sendable, JSON.Coded {
        @Named("S3Bucket")
        public var s3Bucket: String
        @Named("S3BucketOwner")
        public var s3BucketOwner: String?
        @Named("S3KeyPrefix")
        public var s3KeyPrefix: String?

        public init(s3Bucket: String, s3BucketOwner: String? = nil, s3KeyPrefix: String? = nil) {
            self.s3Bucket = s3Bucket
            self.s3BucketOwner = s3BucketOwner
            self.s3KeyPrefix = s3KeyPrefix
        }
    }
}
