import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeTimeToLiveOutput: Hashable, Sendable, JSON.Coded {
        @Named("TimeToLiveDescription")
        public var timeToLiveDescription: Amazon.DynamoDB.TimeToLiveDescription?

        public init(timeToLiveDescription: Amazon.DynamoDB.TimeToLiveDescription? = nil) {
            self.timeToLiveDescription = timeToLiveDescription
        }
    }
}
