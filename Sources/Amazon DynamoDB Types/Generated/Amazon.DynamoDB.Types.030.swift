import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeBulkOperationOutput: Hashable, Sendable, JSON.Coded {
        @Named("BulkOperationDescription")
        public var bulkOperationDescription: Amazon.DynamoDB.BulkOperationDescription

        public init(bulkOperationDescription: Amazon.DynamoDB.BulkOperationDescription) {
            self.bulkOperationDescription = bulkOperationDescription
        }
    }
}
