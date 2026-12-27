import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkOperationVectorBytes: Hashable, Sendable, JSON.Coded {
        @Named("BulkPutVectorBytes")
        public var bulkPutVectorBytes: Int64?

        public init(bulkPutVectorBytes: Int64? = nil) {
            self.bulkPutVectorBytes = bulkPutVectorBytes
        }
    }
}
