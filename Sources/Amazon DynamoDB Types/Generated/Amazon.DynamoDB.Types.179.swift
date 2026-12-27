import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvisionedThroughputOverride: Hashable, Sendable, JSON.Coded {
        @Named("ReadCapacityUnits")
        public var readCapacityUnits: Int64?

        public init(readCapacityUnits: Int64? = nil) {
            self.readCapacityUnits = readCapacityUnits
        }
    }
}
