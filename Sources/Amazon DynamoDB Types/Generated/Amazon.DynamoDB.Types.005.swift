import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WriteRequest: Hashable, Sendable, JSON.Coded {
        @Named("PutRequest")
        public var putRequest: Amazon.DynamoDB.PutRequest?
        @Named("DeleteRequest")
        public var deleteRequest: Amazon.DynamoDB.DeleteRequest?

        public init(putRequest: Amazon.DynamoDB.PutRequest? = nil, deleteRequest: Amazon.DynamoDB.DeleteRequest? = nil) {
            self.putRequest = putRequest
            self.deleteRequest = deleteRequest
        }
    }
}
