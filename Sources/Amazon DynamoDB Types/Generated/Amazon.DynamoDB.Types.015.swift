import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvisionedThroughput: Hashable, Sendable, JSON.Coded {
        @Named("ReadCapacityUnits")
        public var readCapacityUnits: Int64
        @Named("WriteCapacityUnits")
        public var writeCapacityUnits: Int64

        public init(readCapacityUnits: Int64, writeCapacityUnits: Int64) {
            self.readCapacityUnits = readCapacityUnits
            self.writeCapacityUnits = writeCapacityUnits
        }
    }
}
