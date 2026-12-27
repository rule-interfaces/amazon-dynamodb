import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConsumedCapacity: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String?
        @Named("CapacityUnits")
        public var capacityUnits: Double?
        @Named("ReadCapacityUnits")
        public var readCapacityUnits: Double?
        @Named("WriteCapacityUnits")
        public var writeCapacityUnits: Double?
        @Named("Table")
        public var table: Amazon.DynamoDB.Capacity?
        @Named("LocalSecondaryIndexes")
        public var localSecondaryIndexes: [String: Amazon.DynamoDB.Capacity]?
        @Named("GlobalSecondaryIndexes")
        public var globalSecondaryIndexes: [String: Amazon.DynamoDB.Capacity]?
        @Named("VectorIndexes")
        public var vectorIndexes: [String: Amazon.DynamoDB.VectorCapacity]?

        public init(
            tableName: String? = nil,
            capacityUnits: Double? = nil,
            readCapacityUnits: Double? = nil,
            writeCapacityUnits: Double? = nil,
            table: Amazon.DynamoDB.Capacity? = nil,
            localSecondaryIndexes: [String: Amazon.DynamoDB.Capacity]? = nil,
            globalSecondaryIndexes: [String: Amazon.DynamoDB.Capacity]? = nil,
            vectorIndexes: [String: Amazon.DynamoDB.VectorCapacity]? = nil
        ) {
            self.tableName = tableName
            self.capacityUnits = capacityUnits
            self.readCapacityUnits = readCapacityUnits
            self.writeCapacityUnits = writeCapacityUnits
            self.table = table
            self.localSecondaryIndexes = localSecondaryIndexes
            self.globalSecondaryIndexes = globalSecondaryIndexes
            self.vectorIndexes = vectorIndexes
        }
    }
}
