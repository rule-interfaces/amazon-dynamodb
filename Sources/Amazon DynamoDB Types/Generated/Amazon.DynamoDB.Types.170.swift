import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTableDetails: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String
        @Named("TableId")
        public var tableId: String
        @Named("KeySchema")
        public var keySchema: [Amazon.DynamoDB.KeySchemaElement]
        @Named("TableCreationDateTime")
        public var tableCreationDateTime: Double
        @Named("ProvisionedThroughput")
        public var provisionedThroughput: Amazon.DynamoDB.ProvisionedThroughput
        @Named("TableArn")
        public var tableArn: String?
        @Named("TableSizeBytes")
        public var tableSizeBytes: Int64?
        @Named("OnDemandThroughput")
        public var onDemandThroughput: Amazon.DynamoDB.OnDemandThroughput?
        @Named("ItemCount")
        public var itemCount: Int64?
        @Named("BillingMode")
        public var billingMode: Amazon.DynamoDB.SourceTableDetails.BillingMode?

        public init(
            tableName: String,
            tableId: String,
            keySchema: [Amazon.DynamoDB.KeySchemaElement],
            tableCreationDateTime: Double,
            provisionedThroughput: Amazon.DynamoDB.ProvisionedThroughput,
            tableArn: String? = nil,
            tableSizeBytes: Int64? = nil,
            onDemandThroughput: Amazon.DynamoDB.OnDemandThroughput? = nil,
            itemCount: Int64? = nil,
            billingMode: Amazon.DynamoDB.SourceTableDetails.BillingMode? = nil
        ) {
            self.tableName = tableName
            self.tableId = tableId
            self.keySchema = keySchema
            self.tableCreationDateTime = tableCreationDateTime
            self.provisionedThroughput = provisionedThroughput
            self.tableArn = tableArn
            self.tableSizeBytes = tableSizeBytes
            self.onDemandThroughput = onDemandThroughput
            self.itemCount = itemCount
            self.billingMode = billingMode
        }
    }
}

extension Amazon.DynamoDB.SourceTableDetails.BillingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROVISIONED": .provisioned
            case "PAY_PER_REQUEST": .payPerRequest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .provisioned: "PROVISIONED"
        case .payPerRequest: "PAY_PER_REQUEST"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.SourceTableDetails {
    public enum BillingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioned
        case payPerRequest
        case other(String)
    }
}
