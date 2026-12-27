import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnDemandThroughputOverride: Hashable, Sendable, JSON.Coded {
        @Named("MaxReadRequestUnits")
        public var maxReadRequestUnits: Int64?

        public init(maxReadRequestUnits: Int64? = nil) {
            self.maxReadRequestUnits = maxReadRequestUnits
        }
    }
}
