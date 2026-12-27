import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnDemandThroughput: Hashable, Sendable, JSON.Coded {
        @Named("MaxReadRequestUnits")
        public var maxReadRequestUnits: Int64?
        @Named("MaxWriteRequestUnits")
        public var maxWriteRequestUnits: Int64?

        public init(maxReadRequestUnits: Int64? = nil, maxWriteRequestUnits: Int64? = nil) {
            self.maxReadRequestUnits = maxReadRequestUnits
            self.maxWriteRequestUnits = maxWriteRequestUnits
        }
    }
}
