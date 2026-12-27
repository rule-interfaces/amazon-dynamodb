import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalTableWitnessGroupUpdate: Hashable, Sendable, JSON.Coded {
        @Named("Create")
        public var create: Amazon.DynamoDB.CreateGlobalTableWitnessGroupMemberAction?
        @Named("Delete")
        public var delete: Amazon.DynamoDB.DeleteGlobalTableWitnessGroupMemberAction?

        public init(create: Amazon.DynamoDB.CreateGlobalTableWitnessGroupMemberAction? = nil, delete: Amazon.DynamoDB.DeleteGlobalTableWitnessGroupMemberAction? = nil) {
            self.create = create
            self.delete = delete
        }
    }
}
