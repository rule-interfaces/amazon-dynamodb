import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTableFeatureDetails: Hashable, Sendable, JSON.Coded {
        @Named("LocalSecondaryIndexes")
        public var localSecondaryIndexes: [Amazon.DynamoDB.LocalSecondaryIndexInfo]?
        @Named("GlobalSecondaryIndexes")
        public var globalSecondaryIndexes: [Amazon.DynamoDB.GlobalSecondaryIndexInfo]?
        @Named("StreamDescription")
        public var streamDescription: Amazon.DynamoDB.StreamSpecification?
        @Named("TimeToLiveDescription")
        public var timeToLiveDescription: Amazon.DynamoDB.TimeToLiveDescription?
        @Named("SSEDescription")
        public var sseDescription: Amazon.DynamoDB.SSEDescription?
        @Named("VectorIndexes")
        public var vectorIndexes: [Amazon.DynamoDB.VectorIndexInfo]?

        public init(
            localSecondaryIndexes: [Amazon.DynamoDB.LocalSecondaryIndexInfo]? = nil,
            globalSecondaryIndexes: [Amazon.DynamoDB.GlobalSecondaryIndexInfo]? = nil,
            streamDescription: Amazon.DynamoDB.StreamSpecification? = nil,
            timeToLiveDescription: Amazon.DynamoDB.TimeToLiveDescription? = nil,
            sseDescription: Amazon.DynamoDB.SSEDescription? = nil,
            vectorIndexes: [Amazon.DynamoDB.VectorIndexInfo]? = nil
        ) {
            self.localSecondaryIndexes = localSecondaryIndexes
            self.globalSecondaryIndexes = globalSecondaryIndexes
            self.streamDescription = streamDescription
            self.timeToLiveDescription = timeToLiveDescription
            self.sseDescription = sseDescription
            self.vectorIndexes = vectorIndexes
        }
    }
}
