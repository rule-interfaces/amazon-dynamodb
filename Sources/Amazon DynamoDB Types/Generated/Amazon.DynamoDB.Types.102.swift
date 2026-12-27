import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTimeToLiveOutput: Hashable, Sendable, JSON.Coded {
        @Named("TimeToLiveSpecification")
        public var timeToLiveSpecification: Amazon.DynamoDB.TimeToLiveSpecification?

        public init(timeToLiveSpecification: Amazon.DynamoDB.TimeToLiveSpecification? = nil) {
            self.timeToLiveSpecification = timeToLiveSpecification
        }
    }
}
