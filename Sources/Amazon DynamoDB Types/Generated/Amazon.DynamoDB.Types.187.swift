import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkOperationBytes: Hashable, Sendable, JSON.Coded {
        @Named("BulkPutBytes")
        public var bulkPutBytes: Int64?

        public init(bulkPutBytes: Int64? = nil) {
            self.bulkPutBytes = bulkPutBytes
        }
    }
}
