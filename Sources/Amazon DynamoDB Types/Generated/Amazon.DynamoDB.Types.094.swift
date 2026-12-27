import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicationGroupUpdate: Hashable, Sendable, JSON.Coded {
        @Named("Create")
        public var create: Amazon.DynamoDB.CreateReplicationGroupMemberAction?
        @Named("Update")
        public var update: Amazon.DynamoDB.UpdateReplicationGroupMemberAction?
        @Named("Delete")
        public var delete: Amazon.DynamoDB.DeleteReplicationGroupMemberAction?
        @Named("Disassociate")
        public var disassociate: Amazon.DynamoDB.DisassociateReplicationGroupMemberAction?

        public init(
            create: Amazon.DynamoDB.CreateReplicationGroupMemberAction? = nil,
            update: Amazon.DynamoDB.UpdateReplicationGroupMemberAction? = nil,
            delete: Amazon.DynamoDB.DeleteReplicationGroupMemberAction? = nil,
            disassociate: Amazon.DynamoDB.DisassociateReplicationGroupMemberAction? = nil
        ) {
            self.create = create
            self.update = update
            self.delete = delete
            self.disassociate = disassociate
        }
    }
}
