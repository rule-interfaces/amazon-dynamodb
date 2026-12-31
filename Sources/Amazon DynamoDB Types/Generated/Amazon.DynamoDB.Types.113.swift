import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableDescription: Hashable, Sendable, JSON.Coded {
        @Named("AttributeDefinitions")
        public var attributeDefinitions: [Amazon.DynamoDB.AttributeDefinition]?
        @Named("TableName")
        public var tableName: String?
        @Named("KeySchema")
        public var keySchema: [Amazon.DynamoDB.KeySchemaElement]?
        @Named("TableStatus")
        public var tableStatus: Amazon.DynamoDB.TableDescription.TableStatus?
        @Named("CreationDateTime")
        public var creationDateTime: Double?
        @Named("ProvisionedThroughput")
        public var provisionedThroughput: Amazon.DynamoDB.ProvisionedThroughputDescription?
        @Named("TableSizeBytes")
        public var tableSizeBytes: Int64?
        @Named("ItemCount")
        public var itemCount: Int64?
        @Named("TableArn")
        public var tableArn: String?
        @Named("TableId")
        public var tableId: String?
        @Named("BillingModeSummary")
        public var billingModeSummary: Amazon.DynamoDB.BillingModeSummary?
        @Named("LocalSecondaryIndexes")
        public var localSecondaryIndexes: [Amazon.DynamoDB.LocalSecondaryIndexDescription]?
        @Named("GlobalSecondaryIndexes")
        public var globalSecondaryIndexes: [Amazon.DynamoDB.GlobalSecondaryIndexDescription]?
        @Named("StreamSpecification")
        public var streamSpecification: Amazon.DynamoDB.StreamSpecification?
        @Named("LatestStreamLabel")
        public var latestStreamLabel: String?
        @Named("LatestStreamArn")
        public var latestStreamArn: String?
        @Named("GlobalTableVersion")
        public var globalTableVersion: String?
        @Named("Replicas")
        public var replicas: [Amazon.DynamoDB.ReplicaDescription]?
        @Named("GlobalTableWitnesses")
        public var globalTableWitnesses: [Amazon.DynamoDB.GlobalTableWitnessDescription]?
        @Named("GlobalTableSettingsReplicationMode")
        public var globalTableSettingsReplicationMode: Amazon.DynamoDB.TableDescription.GlobalTableSettingsReplicationMode?
        @Named("RestoreSummary")
        public var restoreSummary: Amazon.DynamoDB.RestoreSummary?
        @Named("SSEDescription")
        public var sseDescription: Amazon.DynamoDB.SSEDescription?
        @Named("ArchivalSummary")
        public var archivalSummary: Amazon.DynamoDB.ArchivalSummary?
        @Named("TableClassSummary")
        public var tableClassSummary: Amazon.DynamoDB.TableClassSummary?
        @Named("DeletionProtectionEnabled")
        public var deletionProtectionEnabled: Bool?
        @Named("DisassociationProtectionEnabled")
        public var disassociationProtectionEnabled: Bool?
        @Named("OnDemandThroughput")
        public var onDemandThroughput: Amazon.DynamoDB.OnDemandThroughput?
        @Named("WarmThroughput")
        public var warmThroughput: Amazon.DynamoDB.TableWarmThroughputDescription?
        @Named("MultiRegionConsistency")
        public var multiRegionConsistency: Amazon.DynamoDB.TableDescription.MultiRegionConsistency?
        @Named("VectorIndexes")
        public var vectorIndexes: [Amazon.DynamoDB.VectorIndexDescription]?

        @inline(never)
        public init(
            attributeDefinitions: [Amazon.DynamoDB.AttributeDefinition]? = nil,
            tableName: String? = nil,
            keySchema: [Amazon.DynamoDB.KeySchemaElement]? = nil,
            tableStatus: Amazon.DynamoDB.TableDescription.TableStatus? = nil,
            creationDateTime: Double? = nil,
            provisionedThroughput: Amazon.DynamoDB.ProvisionedThroughputDescription? = nil,
            tableSizeBytes: Int64? = nil,
            itemCount: Int64? = nil,
            tableArn: String? = nil,
            tableId: String? = nil,
            billingModeSummary: Amazon.DynamoDB.BillingModeSummary? = nil,
            localSecondaryIndexes: [Amazon.DynamoDB.LocalSecondaryIndexDescription]? = nil,
            globalSecondaryIndexes: [Amazon.DynamoDB.GlobalSecondaryIndexDescription]? = nil,
            streamSpecification: Amazon.DynamoDB.StreamSpecification? = nil,
            latestStreamLabel: String? = nil,
            latestStreamArn: String? = nil,
            globalTableVersion: String? = nil,
            replicas: [Amazon.DynamoDB.ReplicaDescription]? = nil,
            globalTableWitnesses: [Amazon.DynamoDB.GlobalTableWitnessDescription]? = nil,
            globalTableSettingsReplicationMode: Amazon.DynamoDB.TableDescription.GlobalTableSettingsReplicationMode? = nil,
            restoreSummary: Amazon.DynamoDB.RestoreSummary? = nil,
            sseDescription: Amazon.DynamoDB.SSEDescription? = nil,
            archivalSummary: Amazon.DynamoDB.ArchivalSummary? = nil,
            tableClassSummary: Amazon.DynamoDB.TableClassSummary? = nil,
            deletionProtectionEnabled: Bool? = nil,
            disassociationProtectionEnabled: Bool? = nil,
            onDemandThroughput: Amazon.DynamoDB.OnDemandThroughput? = nil,
            warmThroughput: Amazon.DynamoDB.TableWarmThroughputDescription? = nil,
            multiRegionConsistency: Amazon.DynamoDB.TableDescription.MultiRegionConsistency? = nil,
            vectorIndexes: [Amazon.DynamoDB.VectorIndexDescription]? = nil
        ) {
            self.attributeDefinitions = attributeDefinitions
            self.tableName = tableName
            self.keySchema = keySchema
            self.tableStatus = tableStatus
            self.creationDateTime = creationDateTime
            self.provisionedThroughput = provisionedThroughput
            self.tableSizeBytes = tableSizeBytes
            self.itemCount = itemCount
            self.tableArn = tableArn
            self.tableId = tableId
            self.billingModeSummary = billingModeSummary
            self.localSecondaryIndexes = localSecondaryIndexes
            self.globalSecondaryIndexes = globalSecondaryIndexes
            self.streamSpecification = streamSpecification
            self.latestStreamLabel = latestStreamLabel
            self.latestStreamArn = latestStreamArn
            self.globalTableVersion = globalTableVersion
            self.replicas = replicas
            self.globalTableWitnesses = globalTableWitnesses
            self.globalTableSettingsReplicationMode = globalTableSettingsReplicationMode
            self.restoreSummary = restoreSummary
            self.sseDescription = sseDescription
            self.archivalSummary = archivalSummary
            self.tableClassSummary = tableClassSummary
            self.deletionProtectionEnabled = deletionProtectionEnabled
            self.disassociationProtectionEnabled = disassociationProtectionEnabled
            self.onDemandThroughput = onDemandThroughput
            self.warmThroughput = warmThroughput
            self.multiRegionConsistency = multiRegionConsistency
            self.vectorIndexes = vectorIndexes
        }
    }
}

extension Amazon.DynamoDB.TableDescription.TableStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATING": .creating
            case "UPDATING": .updating
            case "DELETING": .deleting
            case "ACTIVE": .active
            case "INACCESSIBLE_ENCRYPTION_CREDENTIALS": .inaccessibleEncryptionCredentials
            case "ARCHIVING": .archiving
            case "ARCHIVED": .archived
            case "REPLICATION_NOT_AUTHORIZED": .replicationNotAuthorized
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creating: "CREATING"
        case .updating: "UPDATING"
        case .deleting: "DELETING"
        case .active: "ACTIVE"
        case .inaccessibleEncryptionCredentials: "INACCESSIBLE_ENCRYPTION_CREDENTIALS"
        case .archiving: "ARCHIVING"
        case .archived: "ARCHIVED"
        case .replicationNotAuthorized: "REPLICATION_NOT_AUTHORIZED"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.TableDescription.GlobalTableSettingsReplicationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            case "ENABLED_WITH_OVERRIDES": .enabledWithOverrides
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .enabledWithOverrides: "ENABLED_WITH_OVERRIDES"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.TableDescription.MultiRegionConsistency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EVENTUAL": .eventual
            case "STRONG": .strong
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eventual: "EVENTUAL"
        case .strong: "STRONG"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.TableDescription {
    public enum TableStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case updating
        case deleting
        case active
        case inaccessibleEncryptionCredentials
        case archiving
        case archived
        case replicationNotAuthorized
        case other(String)
    }
}

extension Amazon.DynamoDB.TableDescription {
    public enum GlobalTableSettingsReplicationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case enabledWithOverrides
        case other(String)
    }
}

extension Amazon.DynamoDB.TableDescription {
    public enum MultiRegionConsistency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eventual
        case strong
        case other(String)
    }
}
