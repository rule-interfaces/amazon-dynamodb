import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WarmThroughput: Hashable, Sendable, JSON.Coded {
        @Named("ReadUnitsPerSecond")
        public var readUnitsPerSecond: Int64?
        @Named("WriteUnitsPerSecond")
        public var writeUnitsPerSecond: Int64?

        public init(readUnitsPerSecond: Int64? = nil, writeUnitsPerSecond: Int64? = nil) {
            self.readUnitsPerSecond = readUnitsPerSecond
            self.writeUnitsPerSecond = writeUnitsPerSecond
        }
    }
}
