import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisassociateReplicationGroupMemberAction: Hashable, Sendable, JSON.Coded {
        @Named("RegionName")
        public var regionName: String
        @Named("DisassociationMode")
        public let disassociationMode: Amazon.DynamoDB.DisassociateReplicationGroupMemberAction.DisassociationMode

        public init(regionName: String) {
            self.regionName = regionName
            self.disassociationMode = .waitForReplication
        }

        private init(regionName: String, disassociationMode: Amazon.DynamoDB.DisassociateReplicationGroupMemberAction.DisassociationMode) {
            self.regionName = regionName
            self.disassociationMode = disassociationMode
        }
    }
}

extension Amazon.DynamoDB.DisassociateReplicationGroupMemberAction.DisassociationMode {
    public var description: String { rawValue }
}

extension Amazon.DynamoDB.DisassociateReplicationGroupMemberAction {
    public enum DisassociationMode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case waitForReplication = "WAIT_FOR_REPLICATION"
    }
}
