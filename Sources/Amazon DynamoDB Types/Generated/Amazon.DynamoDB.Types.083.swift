import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicaUpdate: Hashable, Sendable, JSON.Coded {
        @Named("Create")
        public var create: Amazon.DynamoDB.CreateReplicaAction?
        @Named("Delete")
        public var delete: Amazon.DynamoDB.DeleteReplicaAction?

        public init(create: Amazon.DynamoDB.CreateReplicaAction? = nil, delete: Amazon.DynamoDB.DeleteReplicaAction? = nil) {
            self.create = create
            self.delete = delete
        }
    }
}
