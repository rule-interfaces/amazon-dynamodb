import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableCreationParameters: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String
        @Named("AttributeDefinitions")
        public var attributeDefinitions: [Amazon.DynamoDB.AttributeDefinition]
        @Named("KeySchema")
        public var keySchema: [Amazon.DynamoDB.KeySchemaElement]
        @Named("BillingMode")
        public var billingMode: Amazon.DynamoDB.TableCreationParameters.BillingMode?
        @Named("ProvisionedThroughput")
        public var provisionedThroughput: Amazon.DynamoDB.ProvisionedThroughput?
        @Named("OnDemandThroughput")
        public var onDemandThroughput: Amazon.DynamoDB.OnDemandThroughput?
        @Named("SSESpecification")
        public var sseSpecification: Amazon.DynamoDB.SSESpecification?
        @Named("GlobalSecondaryIndexes")
        public var globalSecondaryIndexes: [Amazon.DynamoDB.GlobalSecondaryIndex]?
        @Named("VectorIndexes")
        public var vectorIndexes: [Amazon.DynamoDB.VectorIndex]?

        public init(
            tableName: String,
            attributeDefinitions: [Amazon.DynamoDB.AttributeDefinition],
            keySchema: [Amazon.DynamoDB.KeySchemaElement],
            billingMode: Amazon.DynamoDB.TableCreationParameters.BillingMode? = nil,
            provisionedThroughput: Amazon.DynamoDB.ProvisionedThroughput? = nil,
            onDemandThroughput: Amazon.DynamoDB.OnDemandThroughput? = nil,
            sseSpecification: Amazon.DynamoDB.SSESpecification? = nil,
            globalSecondaryIndexes: [Amazon.DynamoDB.GlobalSecondaryIndex]? = nil,
            vectorIndexes: [Amazon.DynamoDB.VectorIndex]? = nil
        ) {
            self.tableName = tableName
            self.attributeDefinitions = attributeDefinitions
            self.keySchema = keySchema
            self.billingMode = billingMode
            self.provisionedThroughput = provisionedThroughput
            self.onDemandThroughput = onDemandThroughput
            self.sseSpecification = sseSpecification
            self.globalSecondaryIndexes = globalSecondaryIndexes
            self.vectorIndexes = vectorIndexes
        }
    }
}

extension Amazon.DynamoDB.TableCreationParameters.BillingMode {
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

extension Amazon.DynamoDB.TableCreationParameters {
    public enum BillingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioned
        case payPerRequest
        case other(String)
    }
}
