import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorIndexUpdate: Hashable, Sendable, JSON.Coded {
        @Named("Create")
        public var create: Amazon.DynamoDB.CreateVectorIndexAction?
        @Named("Delete")
        public var delete: Amazon.DynamoDB.DeleteVectorIndexAction?

        public init(create: Amazon.DynamoDB.CreateVectorIndexAction? = nil, delete: Amazon.DynamoDB.DeleteVectorIndexAction? = nil) {
            self.create = create
            self.delete = delete
        }
    }
}
