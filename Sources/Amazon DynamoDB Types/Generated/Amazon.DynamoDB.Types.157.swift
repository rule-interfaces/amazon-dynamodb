import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capacity: Hashable, Sendable, JSON.Coded {
        @Named("ReadCapacityUnits")
        public var readCapacityUnits: Double?
        @Named("WriteCapacityUnits")
        public var writeCapacityUnits: Double?
        @Named("CapacityUnits")
        public var capacityUnits: Double?

        public init(readCapacityUnits: Double? = nil, writeCapacityUnits: Double? = nil, capacityUnits: Double? = nil) {
            self.readCapacityUnits = readCapacityUnits
            self.writeCapacityUnits = writeCapacityUnits
            self.capacityUnits = capacityUnits
        }
    }
}
