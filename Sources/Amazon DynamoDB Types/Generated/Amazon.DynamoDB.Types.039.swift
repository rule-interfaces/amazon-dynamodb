import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeLimitsOutput: Hashable, Sendable, JSON.Coded {
        @Named("AccountMaxReadCapacityUnits")
        public var accountMaxReadCapacityUnits: Int64?
        @Named("AccountMaxWriteCapacityUnits")
        public var accountMaxWriteCapacityUnits: Int64?
        @Named("TableMaxReadCapacityUnits")
        public var tableMaxReadCapacityUnits: Int64?
        @Named("TableMaxWriteCapacityUnits")
        public var tableMaxWriteCapacityUnits: Int64?

        public init(accountMaxReadCapacityUnits: Int64? = nil, accountMaxWriteCapacityUnits: Int64? = nil, tableMaxReadCapacityUnits: Int64? = nil, tableMaxWriteCapacityUnits: Int64? = nil) {
            self.accountMaxReadCapacityUnits = accountMaxReadCapacityUnits
            self.accountMaxWriteCapacityUnits = accountMaxWriteCapacityUnits
            self.tableMaxReadCapacityUnits = tableMaxReadCapacityUnits
            self.tableMaxWriteCapacityUnits = tableMaxWriteCapacityUnits
        }
    }
}
