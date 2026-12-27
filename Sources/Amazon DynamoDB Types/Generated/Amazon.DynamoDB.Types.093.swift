import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalSecondaryIndexUpdate: Hashable, Sendable, JSON.Coded {
        @Named("Update")
        public var update: Amazon.DynamoDB.UpdateGlobalSecondaryIndexAction?
        @Named("Create")
        public var create: Amazon.DynamoDB.CreateGlobalSecondaryIndexAction?
        @Named("Delete")
        public var delete: Amazon.DynamoDB.DeleteGlobalSecondaryIndexAction?

        public init(
            update: Amazon.DynamoDB.UpdateGlobalSecondaryIndexAction? = nil,
            create: Amazon.DynamoDB.CreateGlobalSecondaryIndexAction? = nil,
            delete: Amazon.DynamoDB.DeleteGlobalSecondaryIndexAction? = nil
        ) {
            self.update = update
            self.create = create
            self.delete = delete
        }
    }
}
