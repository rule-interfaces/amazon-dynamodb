import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeKinesisStreamingDestinationOutput: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String?
        @Named("KinesisDataStreamDestinations")
        public var kinesisDataStreamDestinations: [Amazon.DynamoDB.KinesisDataStreamDestination]?

        public init(tableName: String? = nil, kinesisDataStreamDestinations: [Amazon.DynamoDB.KinesisDataStreamDestination]? = nil) {
            self.tableName = tableName
            self.kinesisDataStreamDestinations = kinesisDataStreamDestinations
        }
    }
}
