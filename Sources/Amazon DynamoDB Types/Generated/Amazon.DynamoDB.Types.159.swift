import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvisionedThroughputDescription: Hashable, Sendable, JSON.Coded {
        @Named("LastIncreaseDateTime")
        public var lastIncreaseDateTime: Double?
        @Named("LastDecreaseDateTime")
        public var lastDecreaseDateTime: Double?
        @Named("NumberOfDecreasesToday")
        public var numberOfDecreasesToday: Int64?
        @Named("ReadCapacityUnits")
        public var readCapacityUnits: Int64?
        @Named("WriteCapacityUnits")
        public var writeCapacityUnits: Int64?

        public init(lastIncreaseDateTime: Double? = nil, lastDecreaseDateTime: Double? = nil, numberOfDecreasesToday: Int64? = nil, readCapacityUnits: Int64? = nil, writeCapacityUnits: Int64? = nil) {
            self.lastIncreaseDateTime = lastIncreaseDateTime
            self.lastDecreaseDateTime = lastDecreaseDateTime
            self.numberOfDecreasesToday = numberOfDecreasesToday
            self.readCapacityUnits = readCapacityUnits
            self.writeCapacityUnits = writeCapacityUnits
        }
    }
}
