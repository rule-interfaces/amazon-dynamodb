public import Amazon_DynamoDB_Types
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonDynamoDBContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            func batchExecuteStatement(_ request: AmazonDynamoDBContracts.API.Request.BatchExecuteStatement) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.BatchExecuteStatementOutput
            func batchGetItem(_ request: AmazonDynamoDBContracts.API.Request.BatchGetItem) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.BatchGetItemOutput
            func batchWriteItem(_ request: AmazonDynamoDBContracts.API.Request.BatchWriteItem) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.BatchWriteItemOutput
            func cancelBulkOperation(_ request: AmazonDynamoDBContracts.API.Request.CancelBulkOperation) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.CancelBulkOperationOutput
            func createBackup(_ request: AmazonDynamoDBContracts.API.Request.CreateBackup) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.CreateBackupOutput
            func createGlobalTable(_ request: AmazonDynamoDBContracts.API.Request.CreateGlobalTable) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.CreateGlobalTableOutput
            func createTable(_ request: AmazonDynamoDBContracts.API.Request.CreateTable) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.CreateTableOutput
            func deleteBackup(_ request: AmazonDynamoDBContracts.API.Request.DeleteBackup) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DeleteBackupOutput
            func deleteItem(_ request: AmazonDynamoDBContracts.API.Request.DeleteItem) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DeleteItemOutput
            func deleteResourcePolicy(_ request: AmazonDynamoDBContracts.API.Request.DeleteResourcePolicy) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DeleteResourcePolicyOutput
            func deleteTable(_ request: AmazonDynamoDBContracts.API.Request.DeleteTable) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DeleteTableOutput
            func describeBackup(_ request: AmazonDynamoDBContracts.API.Request.DescribeBackup) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeBackupOutput
            func describeBulkOperation(_ request: AmazonDynamoDBContracts.API.Request.DescribeBulkOperation) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeBulkOperationOutput
            func describeContinuousBackups(
                _ request: AmazonDynamoDBContracts.API.Request.DescribeContinuousBackups
            ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeContinuousBackupsOutput
            func describeContributorInsights(
                _ request: AmazonDynamoDBContracts.API.Request.DescribeContributorInsights
            ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeContributorInsightsOutput
            func describeEndpoints(_ request: AmazonDynamoDBContracts.API.Request.DescribeEndpoints) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeEndpointsResponse
            func describeExport(_ request: AmazonDynamoDBContracts.API.Request.DescribeExport) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeExportOutput
            func describeGlobalTable(_ request: AmazonDynamoDBContracts.API.Request.DescribeGlobalTable) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeGlobalTableOutput
            func describeGlobalTableSettings(
                _ request: AmazonDynamoDBContracts.API.Request.DescribeGlobalTableSettings
            ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeGlobalTableSettingsOutput
            func describeImport(_ request: AmazonDynamoDBContracts.API.Request.DescribeImport) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeImportOutput
            func describeKinesisStreamingDestination(
                _ request: AmazonDynamoDBContracts.API.Request.DescribeKinesisStreamingDestination
            ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeKinesisStreamingDestinationOutput
            func describeLimits(_ request: AmazonDynamoDBContracts.API.Request.DescribeLimits) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeLimitsOutput
            func describeTable(_ request: AmazonDynamoDBContracts.API.Request.DescribeTable) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeTableOutput
            func describeTableReplicaAutoScaling(
                _ request: AmazonDynamoDBContracts.API.Request.DescribeTableReplicaAutoScaling
            ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeTableReplicaAutoScalingOutput
            func describeTimeToLive(_ request: AmazonDynamoDBContracts.API.Request.DescribeTimeToLive) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeTimeToLiveOutput
            func disableKinesisStreamingDestination(
                _ request: AmazonDynamoDBContracts.API.Request.DisableKinesisStreamingDestination
            ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.KinesisStreamingDestinationOutput
            func enableKinesisStreamingDestination(
                _ request: AmazonDynamoDBContracts.API.Request.EnableKinesisStreamingDestination
            ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.KinesisStreamingDestinationOutput
            func executeStatement(_ request: AmazonDynamoDBContracts.API.Request.ExecuteStatement) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ExecuteStatementOutput
            func executeTransaction(_ request: AmazonDynamoDBContracts.API.Request.ExecuteTransaction) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ExecuteTransactionOutput
            func exportTableToPointInTime(
                _ request: AmazonDynamoDBContracts.API.Request.ExportTableToPointInTime
            ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ExportTableToPointInTimeOutput
            func getItem(_ request: AmazonDynamoDBContracts.API.Request.GetItem) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.GetItemOutput
            func getResourcePolicy(_ request: AmazonDynamoDBContracts.API.Request.GetResourcePolicy) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.GetResourcePolicyOutput
            func importTable(_ request: AmazonDynamoDBContracts.API.Request.ImportTable) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ImportTableOutput
            func listBackups(_ request: AmazonDynamoDBContracts.API.Request.ListBackups) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ListBackupsOutput
            func listBulkOperations(_ request: AmazonDynamoDBContracts.API.Request.ListBulkOperations) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ListBulkOperationsOutput
            func listContributorInsights(_ request: AmazonDynamoDBContracts.API.Request.ListContributorInsights) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ListContributorInsightsOutput
            func listExports(_ request: AmazonDynamoDBContracts.API.Request.ListExports) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ListExportsOutput
            func listGlobalTables(_ request: AmazonDynamoDBContracts.API.Request.ListGlobalTables) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ListGlobalTablesOutput
            func listImports(_ request: AmazonDynamoDBContracts.API.Request.ListImports) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ListImportsOutput
            func listTables(_ request: AmazonDynamoDBContracts.API.Request.ListTables) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ListTablesOutput
            func listTagsOfResource(_ request: AmazonDynamoDBContracts.API.Request.ListTagsOfResource) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ListTagsOfResourceOutput
            func putItem(_ request: AmazonDynamoDBContracts.API.Request.PutItem) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.PutItemOutput
            func putResourcePolicy(_ request: AmazonDynamoDBContracts.API.Request.PutResourcePolicy) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.PutResourcePolicyOutput
            func query(_ request: AmazonDynamoDBContracts.API.Request.Query) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.QueryOutput
            func restoreTableFromBackup(_ request: AmazonDynamoDBContracts.API.Request.RestoreTableFromBackup) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.RestoreTableFromBackupOutput
            func restoreTableToPointInTime(
                _ request: AmazonDynamoDBContracts.API.Request.RestoreTableToPointInTime
            ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.RestoreTableToPointInTimeOutput
            func scan(_ request: AmazonDynamoDBContracts.API.Request.Scan) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ScanOutput
            func searchVectors(_ request: AmazonDynamoDBContracts.API.Request.SearchVectors) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.SearchVectorsOutput
            func startBulkPutItems(_ request: AmazonDynamoDBContracts.API.Request.StartBulkPutItems) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.StartBulkPutItemsOutput
            func tagResource(_ request: AmazonDynamoDBContracts.API.Request.TagResource) async throws(Amazon.DynamoDB.Failure)
            func transactGetItems(_ request: AmazonDynamoDBContracts.API.Request.TransactGetItems) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.TransactGetItemsOutput
            func transactWriteItems(_ request: AmazonDynamoDBContracts.API.Request.TransactWriteItems) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.TransactWriteItemsOutput
            func untagResource(_ request: AmazonDynamoDBContracts.API.Request.UntagResource) async throws(Amazon.DynamoDB.Failure)
            func updateContinuousBackups(_ request: AmazonDynamoDBContracts.API.Request.UpdateContinuousBackups) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.UpdateContinuousBackupsOutput
            func updateContributorInsights(
                _ request: AmazonDynamoDBContracts.API.Request.UpdateContributorInsights
            ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.UpdateContributorInsightsOutput
            func updateGlobalTable(_ request: AmazonDynamoDBContracts.API.Request.UpdateGlobalTable) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.UpdateGlobalTableOutput
            func updateGlobalTableSettings(
                _ request: AmazonDynamoDBContracts.API.Request.UpdateGlobalTableSettings
            ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.UpdateGlobalTableSettingsOutput
            func updateItem(_ request: AmazonDynamoDBContracts.API.Request.UpdateItem) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.UpdateItemOutput
            func updateKinesisStreamingDestination(
                _ request: AmazonDynamoDBContracts.API.Request.UpdateKinesisStreamingDestination
            ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.UpdateKinesisStreamingDestinationOutput
            func updateTable(_ request: AmazonDynamoDBContracts.API.Request.UpdateTable) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.UpdateTableOutput
            func updateTableReplicaAutoScaling(
                _ request: AmazonDynamoDBContracts.API.Request.UpdateTableReplicaAutoScaling
            ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.UpdateTableReplicaAutoScalingOutput
            func updateTimeToLive(_ request: AmazonDynamoDBContracts.API.Request.UpdateTimeToLive) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.UpdateTimeToLiveOutput
        }
    }
}

extension AmazonDynamoDBContracts.API: HTTP.Interface {}

extension AmazonDynamoDBContracts.API.BatchExecuteStatement: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.BatchExecuteStatement"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.BatchExecuteStatement.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.BatchGetItem: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.BatchGetItem"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.BatchGetItem.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.BatchWriteItem: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.BatchWriteItem"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.BatchWriteItem.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.CancelBulkOperation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.CancelBulkOperation"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.CancelBulkOperation.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.CreateBackup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.CreateBackup"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.CreateBackup.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.CreateGlobalTable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.CreateGlobalTable"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.CreateGlobalTable.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.CreateTable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.CreateTable"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.CreateTable.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.DeleteBackup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.DeleteBackup"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.DeleteBackup.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.DeleteItem: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.DeleteItem"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.DeleteItem.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.DeleteResourcePolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.DeleteResourcePolicy"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.DeleteResourcePolicy.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.DeleteTable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.DeleteTable"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.DeleteTable.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.DescribeBackup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.DescribeBackup"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.DescribeBackup.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.DescribeBulkOperation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.DescribeBulkOperation"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.DescribeBulkOperation.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.DescribeContinuousBackups: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.DescribeContinuousBackups"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.DescribeContinuousBackups.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.DescribeContributorInsights: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.DescribeContributorInsights"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.DescribeContributorInsights.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.DescribeEndpoints: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.DescribeEndpoints"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.DescribeEndpoints.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.DescribeExport: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.DescribeExport"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.DescribeExport.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.DescribeGlobalTable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.DescribeGlobalTable"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.DescribeGlobalTable.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.DescribeGlobalTableSettings: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.DescribeGlobalTableSettings"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.DescribeGlobalTableSettings.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.DescribeImport: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.DescribeImport"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.DescribeImport.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.DescribeKinesisStreamingDestination: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.DescribeKinesisStreamingDestination"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.DescribeKinesisStreamingDestination.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.DescribeLimits: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.DescribeLimits"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.DescribeLimits.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.DescribeTable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.DescribeTable"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.DescribeTable.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.DescribeTableReplicaAutoScaling: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.DescribeTableReplicaAutoScaling"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.DescribeTableReplicaAutoScaling.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.DescribeTimeToLive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.DescribeTimeToLive"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.DescribeTimeToLive.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.DisableKinesisStreamingDestination: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.DisableKinesisStreamingDestination"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.DisableKinesisStreamingDestination.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.EnableKinesisStreamingDestination: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.EnableKinesisStreamingDestination"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.EnableKinesisStreamingDestination.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.ExecuteStatement: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.ExecuteStatement"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.ExecuteStatement.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.ExecuteTransaction: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.ExecuteTransaction"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.ExecuteTransaction.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.ExportTableToPointInTime: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.ExportTableToPointInTime"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.ExportTableToPointInTime.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.GetItem: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.GetItem"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.GetItem.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.GetResourcePolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.GetResourcePolicy"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.GetResourcePolicy.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.ImportTable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.ImportTable"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.ImportTable.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.ListBackups: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.ListBackups"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.ListBackups.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.ListBulkOperations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.ListBulkOperations"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.ListBulkOperations.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.ListContributorInsights: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.ListContributorInsights"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.ListContributorInsights.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.ListExports: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.ListExports"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.ListExports.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.ListGlobalTables: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.ListGlobalTables"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.ListGlobalTables.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.ListImports: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.ListImports"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.ListImports.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.ListTables: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.ListTables"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.ListTables.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.ListTagsOfResource: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.ListTagsOfResource"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.ListTagsOfResource.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.PutItem: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.PutItem"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.PutItem.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.PutResourcePolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.PutResourcePolicy"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.PutResourcePolicy.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.Query"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.Query.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.RestoreTableFromBackup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.RestoreTableFromBackup"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.RestoreTableFromBackup.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.RestoreTableToPointInTime: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.RestoreTableToPointInTime"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.RestoreTableToPointInTime.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.Scan: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.Scan"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.Scan.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.SearchVectors: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.SearchVectors"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.SearchVectors.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.StartBulkPutItems: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.StartBulkPutItems"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.StartBulkPutItems.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.TagResource: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.TagResource"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.TagResource.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.TransactGetItems: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.TransactGetItems"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.TransactGetItems.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.TransactWriteItems: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.TransactWriteItems"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.TransactWriteItems.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.UntagResource: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.UntagResource"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.UntagResource.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.UpdateContinuousBackups: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.UpdateContinuousBackups"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.UpdateContinuousBackups.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.UpdateContributorInsights: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.UpdateContributorInsights"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.UpdateContributorInsights.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.UpdateGlobalTable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.UpdateGlobalTable"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.UpdateGlobalTable.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.UpdateGlobalTableSettings: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.UpdateGlobalTableSettings"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.UpdateGlobalTableSettings.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.UpdateItem: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.UpdateItem"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.UpdateItem.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.UpdateKinesisStreamingDestination: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.UpdateKinesisStreamingDestination"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.UpdateKinesisStreamingDestination.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.UpdateTable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.UpdateTable"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.UpdateTable.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.UpdateTableReplicaAutoScaling: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.UpdateTableReplicaAutoScaling"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.UpdateTableReplicaAutoScaling.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API.UpdateTimeToLive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "DynamoDB_20120810.UpdateTimeToLive"))
        HTTP.Body.json(AmazonDynamoDBContracts.API.Request.UpdateTimeToLive.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonDynamoDBContracts.API {
    public enum Request {}
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchExecuteStatement: Hashable, Sendable, JSON.Coded {
        @Named("Statements")
        public var statements: [Amazon.DynamoDB.BatchStatementRequest]
        @Named("ReturnConsumedCapacity")
        public var returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.BatchExecuteStatement.ReturnConsumedCapacity?

        public init(statements: [Amazon.DynamoDB.BatchStatementRequest], returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.BatchExecuteStatement.ReturnConsumedCapacity? = nil) {
            self.statements = statements
            self.returnConsumedCapacity = returnConsumedCapacity
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchGetItem: Hashable, Sendable, JSON.Coded {
        @Named("RequestItems")
        public var requestItems: [String: Amazon.DynamoDB.KeysAndAttributes]
        @Named("ReturnConsumedCapacity")
        public var returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.BatchGetItem.ReturnConsumedCapacity?

        public init(requestItems: [String: Amazon.DynamoDB.KeysAndAttributes], returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.BatchGetItem.ReturnConsumedCapacity? = nil) {
            self.requestItems = requestItems
            self.returnConsumedCapacity = returnConsumedCapacity
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchWriteItem: Hashable, Sendable, JSON.Coded {
        @Named("RequestItems")
        public var requestItems: [String: [Amazon.DynamoDB.WriteRequest]]
        @Named("ReturnConsumedCapacity")
        public var returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.BatchWriteItem.ReturnConsumedCapacity?
        @Named("ReturnItemCollectionMetrics")
        public var returnItemCollectionMetrics: AmazonDynamoDBContracts.API.Request.BatchWriteItem.ReturnItemCollectionMetrics?

        public init(
            requestItems: [String: [Amazon.DynamoDB.WriteRequest]],
            returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.BatchWriteItem.ReturnConsumedCapacity? = nil,
            returnItemCollectionMetrics: AmazonDynamoDBContracts.API.Request.BatchWriteItem.ReturnItemCollectionMetrics? = nil
        ) {
            self.requestItems = requestItems
            self.returnConsumedCapacity = returnConsumedCapacity
            self.returnItemCollectionMetrics = returnItemCollectionMetrics
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelBulkOperation: Hashable, Sendable, JSON.Coded {
        @Named("BulkOperationArn")
        public var bulkOperationArn: String

        public init(bulkOperationArn: String) {
            self.bulkOperationArn = bulkOperationArn
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBackup: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String
        @Named("BackupName")
        public var backupName: String

        public init(tableName: String, backupName: String) {
            self.tableName = tableName
            self.backupName = backupName
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateGlobalTable: Hashable, Sendable, JSON.Coded {
        @Named("GlobalTableName")
        public var globalTableName: String
        @Named("ReplicationGroup")
        public var replicationGroup: [Amazon.DynamoDB.Replica]

        public init(globalTableName: String, replicationGroup: [Amazon.DynamoDB.Replica]) {
            self.globalTableName = globalTableName
            self.replicationGroup = replicationGroup
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTable: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String
        @Named("AttributeDefinitions")
        public var attributeDefinitions: [Amazon.DynamoDB.AttributeDefinition]?
        @Named("KeySchema")
        public var keySchema: [Amazon.DynamoDB.KeySchemaElement]?
        @Named("LocalSecondaryIndexes")
        public var localSecondaryIndexes: [Amazon.DynamoDB.LocalSecondaryIndex]?
        @Named("GlobalSecondaryIndexes")
        public var globalSecondaryIndexes: [Amazon.DynamoDB.GlobalSecondaryIndex]?
        @Named("BillingMode")
        public var billingMode: AmazonDynamoDBContracts.API.Request.CreateTable.BillingMode?
        @Named("ProvisionedThroughput")
        public var provisionedThroughput: Amazon.DynamoDB.ProvisionedThroughput?
        @Named("StreamSpecification")
        public var streamSpecification: Amazon.DynamoDB.StreamSpecification?
        @Named("SSESpecification")
        public var sseSpecification: Amazon.DynamoDB.SSESpecification?
        @Named("Tags")
        public var tags: [Amazon.DynamoDB.Tag]?
        @Named("TableClass")
        public var tableClass: AmazonDynamoDBContracts.API.Request.CreateTable.TableClass?
        @Named("DeletionProtectionEnabled")
        public var deletionProtectionEnabled: Bool?
        @Named("WarmThroughput")
        public var warmThroughput: Amazon.DynamoDB.WarmThroughput?
        @Named("ResourcePolicy")
        public var resourcePolicy: String?
        @Named("OnDemandThroughput")
        public var onDemandThroughput: Amazon.DynamoDB.OnDemandThroughput?
        @Named("GlobalTableSourceArn")
        public var globalTableSourceArn: String?
        @Named("GlobalTableSettingsReplicationMode")
        public var globalTableSettingsReplicationMode: AmazonDynamoDBContracts.API.Request.CreateTable.GlobalTableSettingsReplicationMode?
        @Named("VectorIndexes")
        public var vectorIndexes: [Amazon.DynamoDB.VectorIndex]?

        public init(
            tableName: String,
            attributeDefinitions: [Amazon.DynamoDB.AttributeDefinition]? = nil,
            keySchema: [Amazon.DynamoDB.KeySchemaElement]? = nil,
            localSecondaryIndexes: [Amazon.DynamoDB.LocalSecondaryIndex]? = nil,
            globalSecondaryIndexes: [Amazon.DynamoDB.GlobalSecondaryIndex]? = nil,
            billingMode: AmazonDynamoDBContracts.API.Request.CreateTable.BillingMode? = nil,
            provisionedThroughput: Amazon.DynamoDB.ProvisionedThroughput? = nil,
            streamSpecification: Amazon.DynamoDB.StreamSpecification? = nil,
            sseSpecification: Amazon.DynamoDB.SSESpecification? = nil,
            tags: [Amazon.DynamoDB.Tag]? = nil,
            tableClass: AmazonDynamoDBContracts.API.Request.CreateTable.TableClass? = nil,
            deletionProtectionEnabled: Bool? = nil,
            warmThroughput: Amazon.DynamoDB.WarmThroughput? = nil,
            resourcePolicy: String? = nil,
            onDemandThroughput: Amazon.DynamoDB.OnDemandThroughput? = nil,
            globalTableSourceArn: String? = nil,
            globalTableSettingsReplicationMode: AmazonDynamoDBContracts.API.Request.CreateTable.GlobalTableSettingsReplicationMode? = nil,
            vectorIndexes: [Amazon.DynamoDB.VectorIndex]? = nil
        ) {
            self.tableName = tableName
            self.attributeDefinitions = attributeDefinitions
            self.keySchema = keySchema
            self.localSecondaryIndexes = localSecondaryIndexes
            self.globalSecondaryIndexes = globalSecondaryIndexes
            self.billingMode = billingMode
            self.provisionedThroughput = provisionedThroughput
            self.streamSpecification = streamSpecification
            self.sseSpecification = sseSpecification
            self.tags = tags
            self.tableClass = tableClass
            self.deletionProtectionEnabled = deletionProtectionEnabled
            self.warmThroughput = warmThroughput
            self.resourcePolicy = resourcePolicy
            self.onDemandThroughput = onDemandThroughput
            self.globalTableSourceArn = globalTableSourceArn
            self.globalTableSettingsReplicationMode = globalTableSettingsReplicationMode
            self.vectorIndexes = vectorIndexes
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBackup: Hashable, Sendable, JSON.Coded {
        @Named("BackupArn")
        public var backupArn: String

        public init(backupArn: String) {
            self.backupArn = backupArn
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteItem: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String
        @Named("Key")
        public var key: [String: Amazon.DynamoDB.AttributeValue]
        @Named("Expected")
        public var expected: [String: Amazon.DynamoDB.ExpectedAttributeValue]?
        @Named("ConditionalOperator")
        public var conditionalOperator: AmazonDynamoDBContracts.API.Request.DeleteItem.ConditionalOperator?
        @Named("ReturnValues")
        public var returnValues: AmazonDynamoDBContracts.API.Request.DeleteItem.ReturnValues?
        @Named("ReturnConsumedCapacity")
        public var returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.DeleteItem.ReturnConsumedCapacity?
        @Named("ReturnItemCollectionMetrics")
        public var returnItemCollectionMetrics: AmazonDynamoDBContracts.API.Request.DeleteItem.ReturnItemCollectionMetrics?
        @Named("ConditionExpression")
        public var conditionExpression: String?
        @Named("ExpressionAttributeNames")
        public var expressionAttributeNames: [String: String]?
        @Named("ExpressionAttributeValues")
        public var expressionAttributeValues: [String: Amazon.DynamoDB.AttributeValue]?
        @Named("ReturnValuesOnConditionCheckFailure")
        public var returnValuesOnConditionCheckFailure: AmazonDynamoDBContracts.API.Request.DeleteItem.ReturnValuesOnConditionCheckFailure?

        public init(
            tableName: String,
            key: [String: Amazon.DynamoDB.AttributeValue],
            expected: [String: Amazon.DynamoDB.ExpectedAttributeValue]? = nil,
            conditionalOperator: AmazonDynamoDBContracts.API.Request.DeleteItem.ConditionalOperator? = nil,
            returnValues: AmazonDynamoDBContracts.API.Request.DeleteItem.ReturnValues? = nil,
            returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.DeleteItem.ReturnConsumedCapacity? = nil,
            returnItemCollectionMetrics: AmazonDynamoDBContracts.API.Request.DeleteItem.ReturnItemCollectionMetrics? = nil,
            conditionExpression: String? = nil,
            expressionAttributeNames: [String: String]? = nil,
            expressionAttributeValues: [String: Amazon.DynamoDB.AttributeValue]? = nil,
            returnValuesOnConditionCheckFailure: AmazonDynamoDBContracts.API.Request.DeleteItem.ReturnValuesOnConditionCheckFailure? = nil
        ) {
            self.tableName = tableName
            self.key = key
            self.expected = expected
            self.conditionalOperator = conditionalOperator
            self.returnValues = returnValues
            self.returnConsumedCapacity = returnConsumedCapacity
            self.returnItemCollectionMetrics = returnItemCollectionMetrics
            self.conditionExpression = conditionExpression
            self.expressionAttributeNames = expressionAttributeNames
            self.expressionAttributeValues = expressionAttributeValues
            self.returnValuesOnConditionCheckFailure = returnValuesOnConditionCheckFailure
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteResourcePolicy: Hashable, Sendable, JSON.Coded {
        @Named("ResourceArn")
        public var resourceArn: String
        @Named("ExpectedRevisionId")
        public var expectedRevisionId: String?

        public init(resourceArn: String, expectedRevisionId: String? = nil) {
            self.resourceArn = resourceArn
            self.expectedRevisionId = expectedRevisionId
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteTable: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String

        public init(tableName: String) {
            self.tableName = tableName
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeBackup: Hashable, Sendable, JSON.Coded {
        @Named("BackupArn")
        public var backupArn: String

        public init(backupArn: String) {
            self.backupArn = backupArn
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeBulkOperation: Hashable, Sendable, JSON.Coded {
        @Named("BulkOperationArn")
        public var bulkOperationArn: String

        public init(bulkOperationArn: String) {
            self.bulkOperationArn = bulkOperationArn
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeContinuousBackups: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String

        public init(tableName: String) {
            self.tableName = tableName
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeContributorInsights: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String
        @Named("IndexName")
        public var indexName: String?

        public init(tableName: String, indexName: String? = nil) {
            self.tableName = tableName
            self.indexName = indexName
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeEndpoints: Hashable, Sendable, JSON.Coded {

        public init() {
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeExport: Hashable, Sendable, JSON.Coded {
        @Named("ExportArn")
        public var exportArn: String

        public init(exportArn: String) {
            self.exportArn = exportArn
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeGlobalTable: Hashable, Sendable, JSON.Coded {
        @Named("GlobalTableName")
        public var globalTableName: String

        public init(globalTableName: String) {
            self.globalTableName = globalTableName
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeGlobalTableSettings: Hashable, Sendable, JSON.Coded {
        @Named("GlobalTableName")
        public var globalTableName: String

        public init(globalTableName: String) {
            self.globalTableName = globalTableName
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeImport: Hashable, Sendable, JSON.Coded {
        @Named("ImportArn")
        public var importArn: String

        public init(importArn: String) {
            self.importArn = importArn
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeKinesisStreamingDestination: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String

        public init(tableName: String) {
            self.tableName = tableName
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeLimits: Hashable, Sendable, JSON.Coded {

        public init() {
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeTable: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String

        public init(tableName: String) {
            self.tableName = tableName
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeTableReplicaAutoScaling: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String

        public init(tableName: String) {
            self.tableName = tableName
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeTimeToLive: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String

        public init(tableName: String) {
            self.tableName = tableName
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisableKinesisStreamingDestination: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String
        @Named("StreamArn")
        public var streamArn: String
        @Named("EnableKinesisStreamingConfiguration")
        public var enableKinesisStreamingConfiguration: Amazon.DynamoDB.EnableKinesisStreamingConfiguration?

        public init(tableName: String, streamArn: String, enableKinesisStreamingConfiguration: Amazon.DynamoDB.EnableKinesisStreamingConfiguration? = nil) {
            self.tableName = tableName
            self.streamArn = streamArn
            self.enableKinesisStreamingConfiguration = enableKinesisStreamingConfiguration
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnableKinesisStreamingDestination: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String
        @Named("StreamArn")
        public var streamArn: String
        @Named("EnableKinesisStreamingConfiguration")
        public var enableKinesisStreamingConfiguration: Amazon.DynamoDB.EnableKinesisStreamingConfiguration?

        public init(tableName: String, streamArn: String, enableKinesisStreamingConfiguration: Amazon.DynamoDB.EnableKinesisStreamingConfiguration? = nil) {
            self.tableName = tableName
            self.streamArn = streamArn
            self.enableKinesisStreamingConfiguration = enableKinesisStreamingConfiguration
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecuteStatement: Hashable, Sendable, JSON.Coded {
        @Named("Statement")
        public var statement: String
        @Named("Parameters")
        public var parameters: [Amazon.DynamoDB.AttributeValue]?
        @Named("ConsistentRead")
        public var consistentRead: Bool?
        @Named("NextToken")
        public var nextToken: String?
        @Named("ReturnConsumedCapacity")
        public var returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.ExecuteStatement.ReturnConsumedCapacity?
        @Named("Limit")
        public var limit: Int32?
        @Named("ReturnValuesOnConditionCheckFailure")
        public var returnValuesOnConditionCheckFailure: AmazonDynamoDBContracts.API.Request.ExecuteStatement.ReturnValuesOnConditionCheckFailure?

        public init(
            statement: String,
            parameters: [Amazon.DynamoDB.AttributeValue]? = nil,
            consistentRead: Bool? = nil,
            nextToken: String? = nil,
            returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.ExecuteStatement.ReturnConsumedCapacity? = nil,
            limit: Int32? = nil,
            returnValuesOnConditionCheckFailure: AmazonDynamoDBContracts.API.Request.ExecuteStatement.ReturnValuesOnConditionCheckFailure? = nil
        ) {
            self.statement = statement
            self.parameters = parameters
            self.consistentRead = consistentRead
            self.nextToken = nextToken
            self.returnConsumedCapacity = returnConsumedCapacity
            self.limit = limit
            self.returnValuesOnConditionCheckFailure = returnValuesOnConditionCheckFailure
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecuteTransaction: Hashable, Sendable, JSON.Coded {
        @Named("TransactStatements")
        public var transactStatements: [Amazon.DynamoDB.ParameterizedStatement]
        @Named("ClientRequestToken")
        public var clientRequestToken: String?
        @Named("ReturnConsumedCapacity")
        public var returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.ExecuteTransaction.ReturnConsumedCapacity?

        public init(
            transactStatements: [Amazon.DynamoDB.ParameterizedStatement],
            clientRequestToken: String? = nil,
            returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.ExecuteTransaction.ReturnConsumedCapacity? = nil
        ) {
            self.transactStatements = transactStatements
            self.clientRequestToken = clientRequestToken
            self.returnConsumedCapacity = returnConsumedCapacity
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportTableToPointInTime: Hashable, Sendable, JSON.Coded {
        @Named("TableArn")
        public var tableArn: String
        @Named("S3Bucket")
        public var s3Bucket: String
        @Named("ExportTime")
        public var exportTime: Double?
        @Named("ClientToken")
        public var clientToken: String?
        @Named("S3BucketOwner")
        public var s3BucketOwner: String?
        @Named("S3Prefix")
        public var s3Prefix: String?
        @Named("S3SseAlgorithm")
        public var s3SseAlgorithm: AmazonDynamoDBContracts.API.Request.ExportTableToPointInTime.S3SseAlgorithm?
        @Named("S3SseKmsKeyId")
        public var s3SseKmsKeyId: String?
        @Named("ExportFormat")
        public var exportFormat: AmazonDynamoDBContracts.API.Request.ExportTableToPointInTime.ExportFormat?
        @Named("ExportType")
        public var exportType: AmazonDynamoDBContracts.API.Request.ExportTableToPointInTime.ExportType?
        @Named("IncrementalExportSpecification")
        public var incrementalExportSpecification: Amazon.DynamoDB.IncrementalExportSpecification?
        @Named("FilterSpecification")
        public var filterSpecification: Amazon.DynamoDB.FilterSpecification?

        public init(
            tableArn: String,
            s3Bucket: String,
            exportTime: Double? = nil,
            clientToken: String? = nil,
            s3BucketOwner: String? = nil,
            s3Prefix: String? = nil,
            s3SseAlgorithm: AmazonDynamoDBContracts.API.Request.ExportTableToPointInTime.S3SseAlgorithm? = nil,
            s3SseKmsKeyId: String? = nil,
            exportFormat: AmazonDynamoDBContracts.API.Request.ExportTableToPointInTime.ExportFormat? = nil,
            exportType: AmazonDynamoDBContracts.API.Request.ExportTableToPointInTime.ExportType? = nil,
            incrementalExportSpecification: Amazon.DynamoDB.IncrementalExportSpecification? = nil,
            filterSpecification: Amazon.DynamoDB.FilterSpecification? = nil
        ) {
            self.tableArn = tableArn
            self.s3Bucket = s3Bucket
            self.exportTime = exportTime
            self.clientToken = clientToken
            self.s3BucketOwner = s3BucketOwner
            self.s3Prefix = s3Prefix
            self.s3SseAlgorithm = s3SseAlgorithm
            self.s3SseKmsKeyId = s3SseKmsKeyId
            self.exportFormat = exportFormat
            self.exportType = exportType
            self.incrementalExportSpecification = incrementalExportSpecification
            self.filterSpecification = filterSpecification
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetItem: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String
        @Named("Key")
        public var key: [String: Amazon.DynamoDB.AttributeValue]
        @Named("AttributesToGet")
        public var attributesToGet: [String]?
        @Named("ConsistentRead")
        public var consistentRead: Bool?
        @Named("ReturnConsumedCapacity")
        public var returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.GetItem.ReturnConsumedCapacity?
        @Named("ProjectionExpression")
        public var projectionExpression: String?
        @Named("ExpressionAttributeNames")
        public var expressionAttributeNames: [String: String]?

        public init(
            tableName: String,
            key: [String: Amazon.DynamoDB.AttributeValue],
            attributesToGet: [String]? = nil,
            consistentRead: Bool? = nil,
            returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.GetItem.ReturnConsumedCapacity? = nil,
            projectionExpression: String? = nil,
            expressionAttributeNames: [String: String]? = nil
        ) {
            self.tableName = tableName
            self.key = key
            self.attributesToGet = attributesToGet
            self.consistentRead = consistentRead
            self.returnConsumedCapacity = returnConsumedCapacity
            self.projectionExpression = projectionExpression
            self.expressionAttributeNames = expressionAttributeNames
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetResourcePolicy: Hashable, Sendable, JSON.Coded {
        @Named("ResourceArn")
        public var resourceArn: String

        public init(resourceArn: String) {
            self.resourceArn = resourceArn
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportTable: Hashable, Sendable, JSON.Coded {
        @Named("S3BucketSource")
        public var s3BucketSource: Amazon.DynamoDB.S3BucketSource
        @Named("InputFormat")
        public var inputFormat: AmazonDynamoDBContracts.API.Request.ImportTable.InputFormat
        @Named("TableCreationParameters")
        public var tableCreationParameters: Amazon.DynamoDB.TableCreationParameters
        @Named("ClientToken")
        public var clientToken: String?
        @Named("InputFormatOptions")
        public var inputFormatOptions: Amazon.DynamoDB.InputFormatOptions?
        @Named("InputCompressionType")
        public var inputCompressionType: AmazonDynamoDBContracts.API.Request.ImportTable.InputCompressionType?

        public init(
            s3BucketSource: Amazon.DynamoDB.S3BucketSource,
            inputFormat: AmazonDynamoDBContracts.API.Request.ImportTable.InputFormat,
            tableCreationParameters: Amazon.DynamoDB.TableCreationParameters,
            clientToken: String? = nil,
            inputFormatOptions: Amazon.DynamoDB.InputFormatOptions? = nil,
            inputCompressionType: AmazonDynamoDBContracts.API.Request.ImportTable.InputCompressionType? = nil
        ) {
            self.s3BucketSource = s3BucketSource
            self.inputFormat = inputFormat
            self.tableCreationParameters = tableCreationParameters
            self.clientToken = clientToken
            self.inputFormatOptions = inputFormatOptions
            self.inputCompressionType = inputCompressionType
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBackups: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String?
        @Named("Limit")
        public var limit: Int32?
        @Named("TimeRangeLowerBound")
        public var timeRangeLowerBound: Double?
        @Named("TimeRangeUpperBound")
        public var timeRangeUpperBound: Double?
        @Named("ExclusiveStartBackupArn")
        public var exclusiveStartBackupArn: String?
        @Named("BackupType")
        public var backupType: AmazonDynamoDBContracts.API.Request.ListBackups.BackupType?

        public init(
            tableName: String? = nil,
            limit: Int32? = nil,
            timeRangeLowerBound: Double? = nil,
            timeRangeUpperBound: Double? = nil,
            exclusiveStartBackupArn: String? = nil,
            backupType: AmazonDynamoDBContracts.API.Request.ListBackups.BackupType? = nil
        ) {
            self.tableName = tableName
            self.limit = limit
            self.timeRangeLowerBound = timeRangeLowerBound
            self.timeRangeUpperBound = timeRangeUpperBound
            self.exclusiveStartBackupArn = exclusiveStartBackupArn
            self.backupType = backupType
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBulkOperations: Hashable, Sendable, JSON.Coded {
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(maxResults: Int32? = nil, nextToken: String? = nil) {
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListContributorInsights: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String?
        @Named("NextToken")
        public var nextToken: String?
        @Named("MaxResults")
        public var maxResults: Int32?

        public init(tableName: String? = nil, nextToken: String? = nil, maxResults: Int32? = nil) {
            self.tableName = tableName
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListExports: Hashable, Sendable, JSON.Coded {
        @Named("TableArn")
        public var tableArn: String?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(tableArn: String? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.tableArn = tableArn
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListGlobalTables: Hashable, Sendable, JSON.Coded {
        @Named("ExclusiveStartGlobalTableName")
        public var exclusiveStartGlobalTableName: String?
        @Named("Limit")
        public var limit: Int32?
        @Named("RegionName")
        public var regionName: String?

        public init(exclusiveStartGlobalTableName: String? = nil, limit: Int32? = nil, regionName: String? = nil) {
            self.exclusiveStartGlobalTableName = exclusiveStartGlobalTableName
            self.limit = limit
            self.regionName = regionName
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListImports: Hashable, Sendable, JSON.Coded {
        @Named("TableArn")
        public var tableArn: String?
        @Named("PageSize")
        public var pageSize: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(tableArn: String? = nil, pageSize: Int32? = nil, nextToken: String? = nil) {
            self.tableArn = tableArn
            self.pageSize = pageSize
            self.nextToken = nextToken
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTables: Hashable, Sendable, JSON.Coded {
        @Named("ExclusiveStartTableName")
        public var exclusiveStartTableName: String?
        @Named("Limit")
        public var limit: Int32?

        public init(exclusiveStartTableName: String? = nil, limit: Int32? = nil) {
            self.exclusiveStartTableName = exclusiveStartTableName
            self.limit = limit
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTagsOfResource: Hashable, Sendable, JSON.Coded {
        @Named("ResourceArn")
        public var resourceArn: String
        @Named("NextToken")
        public var nextToken: String?

        public init(resourceArn: String, nextToken: String? = nil) {
            self.resourceArn = resourceArn
            self.nextToken = nextToken
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutItem: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String
        @Named("Item")
        public var item: [String: Amazon.DynamoDB.AttributeValue]
        @Named("Expected")
        public var expected: [String: Amazon.DynamoDB.ExpectedAttributeValue]?
        @Named("ReturnValues")
        public var returnValues: AmazonDynamoDBContracts.API.Request.PutItem.ReturnValues?
        @Named("ReturnConsumedCapacity")
        public var returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.PutItem.ReturnConsumedCapacity?
        @Named("ReturnItemCollectionMetrics")
        public var returnItemCollectionMetrics: AmazonDynamoDBContracts.API.Request.PutItem.ReturnItemCollectionMetrics?
        @Named("ConditionalOperator")
        public var conditionalOperator: AmazonDynamoDBContracts.API.Request.PutItem.ConditionalOperator?
        @Named("ConditionExpression")
        public var conditionExpression: String?
        @Named("ExpressionAttributeNames")
        public var expressionAttributeNames: [String: String]?
        @Named("ExpressionAttributeValues")
        public var expressionAttributeValues: [String: Amazon.DynamoDB.AttributeValue]?
        @Named("ReturnValuesOnConditionCheckFailure")
        public var returnValuesOnConditionCheckFailure: AmazonDynamoDBContracts.API.Request.PutItem.ReturnValuesOnConditionCheckFailure?

        public init(
            tableName: String,
            item: [String: Amazon.DynamoDB.AttributeValue],
            expected: [String: Amazon.DynamoDB.ExpectedAttributeValue]? = nil,
            returnValues: AmazonDynamoDBContracts.API.Request.PutItem.ReturnValues? = nil,
            returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.PutItem.ReturnConsumedCapacity? = nil,
            returnItemCollectionMetrics: AmazonDynamoDBContracts.API.Request.PutItem.ReturnItemCollectionMetrics? = nil,
            conditionalOperator: AmazonDynamoDBContracts.API.Request.PutItem.ConditionalOperator? = nil,
            conditionExpression: String? = nil,
            expressionAttributeNames: [String: String]? = nil,
            expressionAttributeValues: [String: Amazon.DynamoDB.AttributeValue]? = nil,
            returnValuesOnConditionCheckFailure: AmazonDynamoDBContracts.API.Request.PutItem.ReturnValuesOnConditionCheckFailure? = nil
        ) {
            self.tableName = tableName
            self.item = item
            self.expected = expected
            self.returnValues = returnValues
            self.returnConsumedCapacity = returnConsumedCapacity
            self.returnItemCollectionMetrics = returnItemCollectionMetrics
            self.conditionalOperator = conditionalOperator
            self.conditionExpression = conditionExpression
            self.expressionAttributeNames = expressionAttributeNames
            self.expressionAttributeValues = expressionAttributeValues
            self.returnValuesOnConditionCheckFailure = returnValuesOnConditionCheckFailure
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutResourcePolicy: Hashable, Sendable, JSON.Coded {
        @Named("ResourceArn")
        public var resourceArn: String
        @Named("Policy")
        public var policy: String
        @Named("ExpectedRevisionId")
        public var expectedRevisionId: String?
        @Named("ConfirmRemoveSelfResourceAccess")
        public var confirmRemoveSelfResourceAccess: Bool?

        public init(resourceArn: String, policy: String, expectedRevisionId: String? = nil, confirmRemoveSelfResourceAccess: Bool? = nil) {
            self.resourceArn = resourceArn
            self.policy = policy
            self.expectedRevisionId = expectedRevisionId
            self.confirmRemoveSelfResourceAccess = confirmRemoveSelfResourceAccess
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String
        @Named("IndexName")
        public var indexName: String?
        @Named("Select")
        public var select: AmazonDynamoDBContracts.API.Request.Query.Select?
        @Named("AttributesToGet")
        public var attributesToGet: [String]?
        @Named("Limit")
        public var limit: Int32?
        @Named("ConsistentRead")
        public var consistentRead: Bool?
        @Named("KeyConditions")
        public var keyConditions: [String: Amazon.DynamoDB.Condition]?
        @Named("QueryFilter")
        public var queryFilter: [String: Amazon.DynamoDB.Condition]?
        @Named("ConditionalOperator")
        public var conditionalOperator: AmazonDynamoDBContracts.API.Request.Query.ConditionalOperator?
        @Named("ScanIndexForward")
        public var scanIndexForward: Bool?
        @Named("ExclusiveStartKey")
        public var exclusiveStartKey: [String: Amazon.DynamoDB.AttributeValue]?
        @Named("ReturnConsumedCapacity")
        public var returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.Query.ReturnConsumedCapacity?
        @Named("ProjectionExpression")
        public var projectionExpression: String?
        @Named("FilterExpression")
        public var filterExpression: String?
        @Named("KeyConditionExpression")
        public var keyConditionExpression: String?
        @Named("ExpressionAttributeNames")
        public var expressionAttributeNames: [String: String]?
        @Named("ExpressionAttributeValues")
        public var expressionAttributeValues: [String: Amazon.DynamoDB.AttributeValue]?

        public init(
            tableName: String,
            indexName: String? = nil,
            select: AmazonDynamoDBContracts.API.Request.Query.Select? = nil,
            attributesToGet: [String]? = nil,
            limit: Int32? = nil,
            consistentRead: Bool? = nil,
            keyConditions: [String: Amazon.DynamoDB.Condition]? = nil,
            queryFilter: [String: Amazon.DynamoDB.Condition]? = nil,
            conditionalOperator: AmazonDynamoDBContracts.API.Request.Query.ConditionalOperator? = nil,
            scanIndexForward: Bool? = nil,
            exclusiveStartKey: [String: Amazon.DynamoDB.AttributeValue]? = nil,
            returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.Query.ReturnConsumedCapacity? = nil,
            projectionExpression: String? = nil,
            filterExpression: String? = nil,
            keyConditionExpression: String? = nil,
            expressionAttributeNames: [String: String]? = nil,
            expressionAttributeValues: [String: Amazon.DynamoDB.AttributeValue]? = nil
        ) {
            self.tableName = tableName
            self.indexName = indexName
            self.select = select
            self.attributesToGet = attributesToGet
            self.limit = limit
            self.consistentRead = consistentRead
            self.keyConditions = keyConditions
            self.queryFilter = queryFilter
            self.conditionalOperator = conditionalOperator
            self.scanIndexForward = scanIndexForward
            self.exclusiveStartKey = exclusiveStartKey
            self.returnConsumedCapacity = returnConsumedCapacity
            self.projectionExpression = projectionExpression
            self.filterExpression = filterExpression
            self.keyConditionExpression = keyConditionExpression
            self.expressionAttributeNames = expressionAttributeNames
            self.expressionAttributeValues = expressionAttributeValues
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestoreTableFromBackup: Hashable, Sendable, JSON.Coded {
        @Named("TargetTableName")
        public var targetTableName: String
        @Named("BackupArn")
        public var backupArn: String
        @Named("BillingModeOverride")
        public var billingModeOverride: AmazonDynamoDBContracts.API.Request.RestoreTableFromBackup.BillingModeOverride?
        @Named("GlobalSecondaryIndexOverride")
        public var globalSecondaryIndexOverride: [Amazon.DynamoDB.GlobalSecondaryIndex]?
        @Named("LocalSecondaryIndexOverride")
        public var localSecondaryIndexOverride: [Amazon.DynamoDB.LocalSecondaryIndex]?
        @Named("ProvisionedThroughputOverride")
        public var provisionedThroughputOverride: Amazon.DynamoDB.ProvisionedThroughput?
        @Named("OnDemandThroughputOverride")
        public var onDemandThroughputOverride: Amazon.DynamoDB.OnDemandThroughput?
        @Named("SSESpecificationOverride")
        public var sseSpecificationOverride: Amazon.DynamoDB.SSESpecification?
        @Named("VectorIndexOverride")
        public var vectorIndexOverride: [Amazon.DynamoDB.VectorIndex]?

        public init(
            targetTableName: String,
            backupArn: String,
            billingModeOverride: AmazonDynamoDBContracts.API.Request.RestoreTableFromBackup.BillingModeOverride? = nil,
            globalSecondaryIndexOverride: [Amazon.DynamoDB.GlobalSecondaryIndex]? = nil,
            localSecondaryIndexOverride: [Amazon.DynamoDB.LocalSecondaryIndex]? = nil,
            provisionedThroughputOverride: Amazon.DynamoDB.ProvisionedThroughput? = nil,
            onDemandThroughputOverride: Amazon.DynamoDB.OnDemandThroughput? = nil,
            sseSpecificationOverride: Amazon.DynamoDB.SSESpecification? = nil,
            vectorIndexOverride: [Amazon.DynamoDB.VectorIndex]? = nil
        ) {
            self.targetTableName = targetTableName
            self.backupArn = backupArn
            self.billingModeOverride = billingModeOverride
            self.globalSecondaryIndexOverride = globalSecondaryIndexOverride
            self.localSecondaryIndexOverride = localSecondaryIndexOverride
            self.provisionedThroughputOverride = provisionedThroughputOverride
            self.onDemandThroughputOverride = onDemandThroughputOverride
            self.sseSpecificationOverride = sseSpecificationOverride
            self.vectorIndexOverride = vectorIndexOverride
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestoreTableToPointInTime: Hashable, Sendable, JSON.Coded {
        @Named("TargetTableName")
        public var targetTableName: String
        @Named("SourceTableArn")
        public var sourceTableArn: String?
        @Named("SourceTableName")
        public var sourceTableName: String?
        @Named("UseLatestRestorableTime")
        public var useLatestRestorableTime: Bool?
        @Named("RestoreDateTime")
        public var restoreDateTime: Double?
        @Named("BillingModeOverride")
        public var billingModeOverride: AmazonDynamoDBContracts.API.Request.RestoreTableToPointInTime.BillingModeOverride?
        @Named("GlobalSecondaryIndexOverride")
        public var globalSecondaryIndexOverride: [Amazon.DynamoDB.GlobalSecondaryIndex]?
        @Named("LocalSecondaryIndexOverride")
        public var localSecondaryIndexOverride: [Amazon.DynamoDB.LocalSecondaryIndex]?
        @Named("ProvisionedThroughputOverride")
        public var provisionedThroughputOverride: Amazon.DynamoDB.ProvisionedThroughput?
        @Named("OnDemandThroughputOverride")
        public var onDemandThroughputOverride: Amazon.DynamoDB.OnDemandThroughput?
        @Named("SSESpecificationOverride")
        public var sseSpecificationOverride: Amazon.DynamoDB.SSESpecification?
        @Named("VectorIndexOverride")
        public var vectorIndexOverride: [Amazon.DynamoDB.VectorIndex]?

        public init(
            targetTableName: String,
            sourceTableArn: String? = nil,
            sourceTableName: String? = nil,
            useLatestRestorableTime: Bool? = nil,
            restoreDateTime: Double? = nil,
            billingModeOverride: AmazonDynamoDBContracts.API.Request.RestoreTableToPointInTime.BillingModeOverride? = nil,
            globalSecondaryIndexOverride: [Amazon.DynamoDB.GlobalSecondaryIndex]? = nil,
            localSecondaryIndexOverride: [Amazon.DynamoDB.LocalSecondaryIndex]? = nil,
            provisionedThroughputOverride: Amazon.DynamoDB.ProvisionedThroughput? = nil,
            onDemandThroughputOverride: Amazon.DynamoDB.OnDemandThroughput? = nil,
            sseSpecificationOverride: Amazon.DynamoDB.SSESpecification? = nil,
            vectorIndexOverride: [Amazon.DynamoDB.VectorIndex]? = nil
        ) {
            self.targetTableName = targetTableName
            self.sourceTableArn = sourceTableArn
            self.sourceTableName = sourceTableName
            self.useLatestRestorableTime = useLatestRestorableTime
            self.restoreDateTime = restoreDateTime
            self.billingModeOverride = billingModeOverride
            self.globalSecondaryIndexOverride = globalSecondaryIndexOverride
            self.localSecondaryIndexOverride = localSecondaryIndexOverride
            self.provisionedThroughputOverride = provisionedThroughputOverride
            self.onDemandThroughputOverride = onDemandThroughputOverride
            self.sseSpecificationOverride = sseSpecificationOverride
            self.vectorIndexOverride = vectorIndexOverride
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scan: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String
        @Named("IndexName")
        public var indexName: String?
        @Named("AttributesToGet")
        public var attributesToGet: [String]?
        @Named("Limit")
        public var limit: Int32?
        @Named("Select")
        public var select: AmazonDynamoDBContracts.API.Request.Scan.Select?
        @Named("ScanFilter")
        public var scanFilter: [String: Amazon.DynamoDB.Condition]?
        @Named("ConditionalOperator")
        public var conditionalOperator: AmazonDynamoDBContracts.API.Request.Scan.ConditionalOperator?
        @Named("ExclusiveStartKey")
        public var exclusiveStartKey: [String: Amazon.DynamoDB.AttributeValue]?
        @Named("ReturnConsumedCapacity")
        public var returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.Scan.ReturnConsumedCapacity?
        @Named("TotalSegments")
        public var totalSegments: Int32?
        @Named("Segment")
        public var segment: Int32?
        @Named("ProjectionExpression")
        public var projectionExpression: String?
        @Named("FilterExpression")
        public var filterExpression: String?
        @Named("ExpressionAttributeNames")
        public var expressionAttributeNames: [String: String]?
        @Named("ExpressionAttributeValues")
        public var expressionAttributeValues: [String: Amazon.DynamoDB.AttributeValue]?
        @Named("ConsistentRead")
        public var consistentRead: Bool?

        public init(
            tableName: String,
            indexName: String? = nil,
            attributesToGet: [String]? = nil,
            limit: Int32? = nil,
            select: AmazonDynamoDBContracts.API.Request.Scan.Select? = nil,
            scanFilter: [String: Amazon.DynamoDB.Condition]? = nil,
            conditionalOperator: AmazonDynamoDBContracts.API.Request.Scan.ConditionalOperator? = nil,
            exclusiveStartKey: [String: Amazon.DynamoDB.AttributeValue]? = nil,
            returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.Scan.ReturnConsumedCapacity? = nil,
            totalSegments: Int32? = nil,
            segment: Int32? = nil,
            projectionExpression: String? = nil,
            filterExpression: String? = nil,
            expressionAttributeNames: [String: String]? = nil,
            expressionAttributeValues: [String: Amazon.DynamoDB.AttributeValue]? = nil,
            consistentRead: Bool? = nil
        ) {
            self.tableName = tableName
            self.indexName = indexName
            self.attributesToGet = attributesToGet
            self.limit = limit
            self.select = select
            self.scanFilter = scanFilter
            self.conditionalOperator = conditionalOperator
            self.exclusiveStartKey = exclusiveStartKey
            self.returnConsumedCapacity = returnConsumedCapacity
            self.totalSegments = totalSegments
            self.segment = segment
            self.projectionExpression = projectionExpression
            self.filterExpression = filterExpression
            self.expressionAttributeNames = expressionAttributeNames
            self.expressionAttributeValues = expressionAttributeValues
            self.consistentRead = consistentRead
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchVectors: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String
        @Named("IndexName")
        public var indexName: String
        @Named("SearchVector")
        public var searchVector: [Amazon.DynamoDB.AttributeValue]
        @Named("TopK")
        public var topK: Int32
        @Named("ReturnConsumedCapacity")
        public var returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.SearchVectors.ReturnConsumedCapacity?
        @Named("ExpressionAttributeNames")
        public var expressionAttributeNames: [String: String]?
        @Named("ExpressionAttributeValues")
        public var expressionAttributeValues: [String: Amazon.DynamoDB.AttributeValue]?
        @Named("ProjectionExpression")
        public var projectionExpression: String?
        @Named("SearchConditionExpression")
        public var searchConditionExpression: String?

        public init(
            tableName: String,
            indexName: String,
            searchVector: [Amazon.DynamoDB.AttributeValue],
            topK: Int32,
            returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.SearchVectors.ReturnConsumedCapacity? = nil,
            expressionAttributeNames: [String: String]? = nil,
            expressionAttributeValues: [String: Amazon.DynamoDB.AttributeValue]? = nil,
            projectionExpression: String? = nil,
            searchConditionExpression: String? = nil
        ) {
            self.tableName = tableName
            self.indexName = indexName
            self.searchVector = searchVector
            self.topK = topK
            self.returnConsumedCapacity = returnConsumedCapacity
            self.expressionAttributeNames = expressionAttributeNames
            self.expressionAttributeValues = expressionAttributeValues
            self.projectionExpression = projectionExpression
            self.searchConditionExpression = searchConditionExpression
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartBulkPutItems: Hashable, Sendable, JSON.Coded {
        @Named("InputS3Configuration")
        public var inputS3Configuration: Amazon.DynamoDB.InputS3Configuration
        @Named("OutputS3Configuration")
        public var outputS3Configuration: Amazon.DynamoDB.OutputS3Configuration
        @Named("TableName")
        public var tableName: String
        @Named("ClientToken")
        public var clientToken: String?
        @Named("MaxWriteRequestUnits")
        public var maxWriteRequestUnits: Int64?
        @Named("PerformanceTier")
        public var performanceTier: AmazonDynamoDBContracts.API.Request.StartBulkPutItems.PerformanceTier?

        public init(
            inputS3Configuration: Amazon.DynamoDB.InputS3Configuration,
            outputS3Configuration: Amazon.DynamoDB.OutputS3Configuration,
            tableName: String,
            clientToken: String? = nil,
            maxWriteRequestUnits: Int64? = nil,
            performanceTier: AmazonDynamoDBContracts.API.Request.StartBulkPutItems.PerformanceTier? = nil
        ) {
            self.inputS3Configuration = inputS3Configuration
            self.outputS3Configuration = outputS3Configuration
            self.tableName = tableName
            self.clientToken = clientToken
            self.maxWriteRequestUnits = maxWriteRequestUnits
            self.performanceTier = performanceTier
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagResource: Hashable, Sendable, JSON.Coded {
        @Named("ResourceArn")
        public var resourceArn: String
        @Named("Tags")
        public var tags: [Amazon.DynamoDB.Tag]

        public init(resourceArn: String, tags: [Amazon.DynamoDB.Tag]) {
            self.resourceArn = resourceArn
            self.tags = tags
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactGetItems: Hashable, Sendable, JSON.Coded {
        @Named("TransactItems")
        public var transactItems: [Amazon.DynamoDB.TransactGetItem]
        @Named("ReturnConsumedCapacity")
        public var returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.TransactGetItems.ReturnConsumedCapacity?

        public init(transactItems: [Amazon.DynamoDB.TransactGetItem], returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.TransactGetItems.ReturnConsumedCapacity? = nil) {
            self.transactItems = transactItems
            self.returnConsumedCapacity = returnConsumedCapacity
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactWriteItems: Hashable, Sendable, JSON.Coded {
        @Named("TransactItems")
        public var transactItems: [Amazon.DynamoDB.TransactWriteItem]
        @Named("ReturnConsumedCapacity")
        public var returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.TransactWriteItems.ReturnConsumedCapacity?
        @Named("ReturnItemCollectionMetrics")
        public var returnItemCollectionMetrics: AmazonDynamoDBContracts.API.Request.TransactWriteItems.ReturnItemCollectionMetrics?
        @Named("ClientRequestToken")
        public var clientRequestToken: String?

        public init(
            transactItems: [Amazon.DynamoDB.TransactWriteItem],
            returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.TransactWriteItems.ReturnConsumedCapacity? = nil,
            returnItemCollectionMetrics: AmazonDynamoDBContracts.API.Request.TransactWriteItems.ReturnItemCollectionMetrics? = nil,
            clientRequestToken: String? = nil
        ) {
            self.transactItems = transactItems
            self.returnConsumedCapacity = returnConsumedCapacity
            self.returnItemCollectionMetrics = returnItemCollectionMetrics
            self.clientRequestToken = clientRequestToken
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UntagResource: Hashable, Sendable, JSON.Coded {
        @Named("ResourceArn")
        public var resourceArn: String
        @Named("TagKeys")
        public var tagKeys: [String]

        public init(resourceArn: String, tagKeys: [String]) {
            self.resourceArn = resourceArn
            self.tagKeys = tagKeys
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateContinuousBackups: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String
        @Named("PointInTimeRecoverySpecification")
        public var pointInTimeRecoverySpecification: Amazon.DynamoDB.PointInTimeRecoverySpecification

        public init(tableName: String, pointInTimeRecoverySpecification: Amazon.DynamoDB.PointInTimeRecoverySpecification) {
            self.tableName = tableName
            self.pointInTimeRecoverySpecification = pointInTimeRecoverySpecification
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateContributorInsights: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String
        @Named("ContributorInsightsAction")
        public var contributorInsightsAction: AmazonDynamoDBContracts.API.Request.UpdateContributorInsights.ContributorInsightsAction
        @Named("IndexName")
        public var indexName: String?
        @Named("ContributorInsightsMode")
        public var contributorInsightsMode: AmazonDynamoDBContracts.API.Request.UpdateContributorInsights.ContributorInsightsMode?

        public init(
            tableName: String,
            contributorInsightsAction: AmazonDynamoDBContracts.API.Request.UpdateContributorInsights.ContributorInsightsAction,
            indexName: String? = nil,
            contributorInsightsMode: AmazonDynamoDBContracts.API.Request.UpdateContributorInsights.ContributorInsightsMode? = nil
        ) {
            self.tableName = tableName
            self.contributorInsightsAction = contributorInsightsAction
            self.indexName = indexName
            self.contributorInsightsMode = contributorInsightsMode
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateGlobalTable: Hashable, Sendable, JSON.Coded {
        @Named("GlobalTableName")
        public var globalTableName: String
        @Named("ReplicaUpdates")
        public var replicaUpdates: [Amazon.DynamoDB.ReplicaUpdate]

        public init(globalTableName: String, replicaUpdates: [Amazon.DynamoDB.ReplicaUpdate]) {
            self.globalTableName = globalTableName
            self.replicaUpdates = replicaUpdates
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateGlobalTableSettings: Hashable, Sendable, JSON.Coded {
        @Named("GlobalTableName")
        public var globalTableName: String
        @Named("GlobalTableBillingMode")
        public var globalTableBillingMode: AmazonDynamoDBContracts.API.Request.UpdateGlobalTableSettings.GlobalTableBillingMode?
        @Named("GlobalTableProvisionedWriteCapacityUnits")
        public var globalTableProvisionedWriteCapacityUnits: Int64?
        @Named("GlobalTableProvisionedWriteCapacityAutoScalingSettingsUpdate")
        public var globalTableProvisionedWriteCapacityAutoScalingSettingsUpdate: Amazon.DynamoDB.AutoScalingSettingsUpdate?
        @Named("GlobalTableGlobalSecondaryIndexSettingsUpdate")
        public var globalTableGlobalSecondaryIndexSettingsUpdate: [Amazon.DynamoDB.GlobalTableGlobalSecondaryIndexSettingsUpdate]?
        @Named("ReplicaSettingsUpdate")
        public var replicaSettingsUpdate: [Amazon.DynamoDB.ReplicaSettingsUpdate]?

        public init(
            globalTableName: String,
            globalTableBillingMode: AmazonDynamoDBContracts.API.Request.UpdateGlobalTableSettings.GlobalTableBillingMode? = nil,
            globalTableProvisionedWriteCapacityUnits: Int64? = nil,
            globalTableProvisionedWriteCapacityAutoScalingSettingsUpdate: Amazon.DynamoDB.AutoScalingSettingsUpdate? = nil,
            globalTableGlobalSecondaryIndexSettingsUpdate: [Amazon.DynamoDB.GlobalTableGlobalSecondaryIndexSettingsUpdate]? = nil,
            replicaSettingsUpdate: [Amazon.DynamoDB.ReplicaSettingsUpdate]? = nil
        ) {
            self.globalTableName = globalTableName
            self.globalTableBillingMode = globalTableBillingMode
            self.globalTableProvisionedWriteCapacityUnits = globalTableProvisionedWriteCapacityUnits
            self.globalTableProvisionedWriteCapacityAutoScalingSettingsUpdate = globalTableProvisionedWriteCapacityAutoScalingSettingsUpdate
            self.globalTableGlobalSecondaryIndexSettingsUpdate = globalTableGlobalSecondaryIndexSettingsUpdate
            self.replicaSettingsUpdate = replicaSettingsUpdate
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateItem: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String
        @Named("Key")
        public var key: [String: Amazon.DynamoDB.AttributeValue]
        @Named("AttributeUpdates")
        public var attributeUpdates: [String: Amazon.DynamoDB.AttributeValueUpdate]?
        @Named("Expected")
        public var expected: [String: Amazon.DynamoDB.ExpectedAttributeValue]?
        @Named("ConditionalOperator")
        public var conditionalOperator: AmazonDynamoDBContracts.API.Request.UpdateItem.ConditionalOperator?
        @Named("ReturnValues")
        public var returnValues: AmazonDynamoDBContracts.API.Request.UpdateItem.ReturnValues?
        @Named("ReturnConsumedCapacity")
        public var returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.UpdateItem.ReturnConsumedCapacity?
        @Named("ReturnItemCollectionMetrics")
        public var returnItemCollectionMetrics: AmazonDynamoDBContracts.API.Request.UpdateItem.ReturnItemCollectionMetrics?
        @Named("UpdateExpression")
        public var updateExpression: String?
        @Named("ConditionExpression")
        public var conditionExpression: String?
        @Named("ExpressionAttributeNames")
        public var expressionAttributeNames: [String: String]?
        @Named("ExpressionAttributeValues")
        public var expressionAttributeValues: [String: Amazon.DynamoDB.AttributeValue]?
        @Named("ReturnValuesOnConditionCheckFailure")
        public var returnValuesOnConditionCheckFailure: AmazonDynamoDBContracts.API.Request.UpdateItem.ReturnValuesOnConditionCheckFailure?

        public init(
            tableName: String,
            key: [String: Amazon.DynamoDB.AttributeValue],
            attributeUpdates: [String: Amazon.DynamoDB.AttributeValueUpdate]? = nil,
            expected: [String: Amazon.DynamoDB.ExpectedAttributeValue]? = nil,
            conditionalOperator: AmazonDynamoDBContracts.API.Request.UpdateItem.ConditionalOperator? = nil,
            returnValues: AmazonDynamoDBContracts.API.Request.UpdateItem.ReturnValues? = nil,
            returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.UpdateItem.ReturnConsumedCapacity? = nil,
            returnItemCollectionMetrics: AmazonDynamoDBContracts.API.Request.UpdateItem.ReturnItemCollectionMetrics? = nil,
            updateExpression: String? = nil,
            conditionExpression: String? = nil,
            expressionAttributeNames: [String: String]? = nil,
            expressionAttributeValues: [String: Amazon.DynamoDB.AttributeValue]? = nil,
            returnValuesOnConditionCheckFailure: AmazonDynamoDBContracts.API.Request.UpdateItem.ReturnValuesOnConditionCheckFailure? = nil
        ) {
            self.tableName = tableName
            self.key = key
            self.attributeUpdates = attributeUpdates
            self.expected = expected
            self.conditionalOperator = conditionalOperator
            self.returnValues = returnValues
            self.returnConsumedCapacity = returnConsumedCapacity
            self.returnItemCollectionMetrics = returnItemCollectionMetrics
            self.updateExpression = updateExpression
            self.conditionExpression = conditionExpression
            self.expressionAttributeNames = expressionAttributeNames
            self.expressionAttributeValues = expressionAttributeValues
            self.returnValuesOnConditionCheckFailure = returnValuesOnConditionCheckFailure
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateKinesisStreamingDestination: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String
        @Named("StreamArn")
        public var streamArn: String
        @Named("UpdateKinesisStreamingConfiguration")
        public var updateKinesisStreamingConfiguration: Amazon.DynamoDB.UpdateKinesisStreamingConfiguration?

        public init(tableName: String, streamArn: String, updateKinesisStreamingConfiguration: Amazon.DynamoDB.UpdateKinesisStreamingConfiguration? = nil) {
            self.tableName = tableName
            self.streamArn = streamArn
            self.updateKinesisStreamingConfiguration = updateKinesisStreamingConfiguration
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTable: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String
        @Named("AttributeDefinitions")
        public var attributeDefinitions: [Amazon.DynamoDB.AttributeDefinition]?
        @Named("BillingMode")
        public var billingMode: AmazonDynamoDBContracts.API.Request.UpdateTable.BillingMode?
        @Named("ProvisionedThroughput")
        public var provisionedThroughput: Amazon.DynamoDB.ProvisionedThroughput?
        @Named("GlobalSecondaryIndexUpdates")
        public var globalSecondaryIndexUpdates: [Amazon.DynamoDB.GlobalSecondaryIndexUpdate]?
        @Named("StreamSpecification")
        public var streamSpecification: Amazon.DynamoDB.StreamSpecification?
        @Named("SSESpecification")
        public var sseSpecification: Amazon.DynamoDB.SSESpecification?
        @Named("ReplicaUpdates")
        public var replicaUpdates: [Amazon.DynamoDB.ReplicationGroupUpdate]?
        @Named("TableClass")
        public var tableClass: AmazonDynamoDBContracts.API.Request.UpdateTable.TableClass?
        @Named("DeletionProtectionEnabled")
        public var deletionProtectionEnabled: Bool?
        @Named("MultiRegionConsistency")
        public var multiRegionConsistency: AmazonDynamoDBContracts.API.Request.UpdateTable.MultiRegionConsistency?
        @Named("GlobalTableWitnessUpdates")
        public var globalTableWitnessUpdates: [Amazon.DynamoDB.GlobalTableWitnessGroupUpdate]?
        @Named("OnDemandThroughput")
        public var onDemandThroughput: Amazon.DynamoDB.OnDemandThroughput?
        @Named("WarmThroughput")
        public var warmThroughput: Amazon.DynamoDB.WarmThroughput?
        @Named("GlobalTableSettingsReplicationMode")
        public var globalTableSettingsReplicationMode: AmazonDynamoDBContracts.API.Request.UpdateTable.GlobalTableSettingsReplicationMode?
        @Named("DisassociationProtectionEnabled")
        public var disassociationProtectionEnabled: Bool?
        @Named("VectorIndexUpdates")
        public var vectorIndexUpdates: [Amazon.DynamoDB.VectorIndexUpdate]?

        public init(
            tableName: String,
            attributeDefinitions: [Amazon.DynamoDB.AttributeDefinition]? = nil,
            billingMode: AmazonDynamoDBContracts.API.Request.UpdateTable.BillingMode? = nil,
            provisionedThroughput: Amazon.DynamoDB.ProvisionedThroughput? = nil,
            globalSecondaryIndexUpdates: [Amazon.DynamoDB.GlobalSecondaryIndexUpdate]? = nil,
            streamSpecification: Amazon.DynamoDB.StreamSpecification? = nil,
            sseSpecification: Amazon.DynamoDB.SSESpecification? = nil,
            replicaUpdates: [Amazon.DynamoDB.ReplicationGroupUpdate]? = nil,
            tableClass: AmazonDynamoDBContracts.API.Request.UpdateTable.TableClass? = nil,
            deletionProtectionEnabled: Bool? = nil,
            multiRegionConsistency: AmazonDynamoDBContracts.API.Request.UpdateTable.MultiRegionConsistency? = nil,
            globalTableWitnessUpdates: [Amazon.DynamoDB.GlobalTableWitnessGroupUpdate]? = nil,
            onDemandThroughput: Amazon.DynamoDB.OnDemandThroughput? = nil,
            warmThroughput: Amazon.DynamoDB.WarmThroughput? = nil,
            globalTableSettingsReplicationMode: AmazonDynamoDBContracts.API.Request.UpdateTable.GlobalTableSettingsReplicationMode? = nil,
            disassociationProtectionEnabled: Bool? = nil,
            vectorIndexUpdates: [Amazon.DynamoDB.VectorIndexUpdate]? = nil
        ) {
            self.tableName = tableName
            self.attributeDefinitions = attributeDefinitions
            self.billingMode = billingMode
            self.provisionedThroughput = provisionedThroughput
            self.globalSecondaryIndexUpdates = globalSecondaryIndexUpdates
            self.streamSpecification = streamSpecification
            self.sseSpecification = sseSpecification
            self.replicaUpdates = replicaUpdates
            self.tableClass = tableClass
            self.deletionProtectionEnabled = deletionProtectionEnabled
            self.multiRegionConsistency = multiRegionConsistency
            self.globalTableWitnessUpdates = globalTableWitnessUpdates
            self.onDemandThroughput = onDemandThroughput
            self.warmThroughput = warmThroughput
            self.globalTableSettingsReplicationMode = globalTableSettingsReplicationMode
            self.disassociationProtectionEnabled = disassociationProtectionEnabled
            self.vectorIndexUpdates = vectorIndexUpdates
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTableReplicaAutoScaling: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String
        @Named("GlobalSecondaryIndexUpdates")
        public var globalSecondaryIndexUpdates: [Amazon.DynamoDB.GlobalSecondaryIndexAutoScalingUpdate]?
        @Named("ProvisionedWriteCapacityAutoScalingUpdate")
        public var provisionedWriteCapacityAutoScalingUpdate: Amazon.DynamoDB.AutoScalingSettingsUpdate?
        @Named("ReplicaUpdates")
        public var replicaUpdates: [Amazon.DynamoDB.ReplicaAutoScalingUpdate]?

        public init(
            tableName: String,
            globalSecondaryIndexUpdates: [Amazon.DynamoDB.GlobalSecondaryIndexAutoScalingUpdate]? = nil,
            provisionedWriteCapacityAutoScalingUpdate: Amazon.DynamoDB.AutoScalingSettingsUpdate? = nil,
            replicaUpdates: [Amazon.DynamoDB.ReplicaAutoScalingUpdate]? = nil
        ) {
            self.tableName = tableName
            self.globalSecondaryIndexUpdates = globalSecondaryIndexUpdates
            self.provisionedWriteCapacityAutoScalingUpdate = provisionedWriteCapacityAutoScalingUpdate
            self.replicaUpdates = replicaUpdates
        }
    }
}

extension AmazonDynamoDBContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTimeToLive: Hashable, Sendable, JSON.Coded {
        @Named("TableName")
        public var tableName: String
        @Named("TimeToLiveSpecification")
        public var timeToLiveSpecification: Amazon.DynamoDB.TimeToLiveSpecification

        public init(tableName: String, timeToLiveSpecification: Amazon.DynamoDB.TimeToLiveSpecification) {
            self.tableName = tableName
            self.timeToLiveSpecification = timeToLiveSpecification
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.BatchExecuteStatement.ReturnConsumedCapacity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEXES": .indexes
            case "TOTAL": .total
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexes: "INDEXES"
        case .total: "TOTAL"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.BatchExecuteStatement {
    public enum ReturnConsumedCapacity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexes
        case total
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.BatchGetItem.ReturnConsumedCapacity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEXES": .indexes
            case "TOTAL": .total
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexes: "INDEXES"
        case .total: "TOTAL"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.BatchGetItem {
    public enum ReturnConsumedCapacity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexes
        case total
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.BatchWriteItem.ReturnConsumedCapacity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEXES": .indexes
            case "TOTAL": .total
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexes: "INDEXES"
        case .total: "TOTAL"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.BatchWriteItem.ReturnItemCollectionMetrics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SIZE": .size
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .size: "SIZE"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.BatchWriteItem {
    public enum ReturnConsumedCapacity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexes
        case total
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.BatchWriteItem {
    public enum ReturnItemCollectionMetrics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case size
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.CreateTable.BillingMode {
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

extension AmazonDynamoDBContracts.API.Request.CreateTable.TableClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "STANDARD_INFREQUENT_ACCESS": .standardInfrequentAccess
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .standardInfrequentAccess: "STANDARD_INFREQUENT_ACCESS"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.CreateTable.GlobalTableSettingsReplicationMode {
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

extension AmazonDynamoDBContracts.API.Request.CreateTable {
    public enum BillingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioned
        case payPerRequest
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.CreateTable {
    public enum TableClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case standardInfrequentAccess
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.CreateTable {
    public enum GlobalTableSettingsReplicationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case enabledWithOverrides
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.DeleteItem.ConditionalOperator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AND": .and
            case "OR": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "AND"
        case .or: "OR"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.DeleteItem.ReturnValues {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "ALL_OLD": .allOld
            case "UPDATED_OLD": .updatedOld
            case "ALL_NEW": .allNew
            case "UPDATED_NEW": .updatedNew
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .allOld: "ALL_OLD"
        case .updatedOld: "UPDATED_OLD"
        case .allNew: "ALL_NEW"
        case .updatedNew: "UPDATED_NEW"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.DeleteItem.ReturnConsumedCapacity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEXES": .indexes
            case "TOTAL": .total
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexes: "INDEXES"
        case .total: "TOTAL"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.DeleteItem.ReturnItemCollectionMetrics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SIZE": .size
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .size: "SIZE"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.DeleteItem.ReturnValuesOnConditionCheckFailure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_OLD": .allOld
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allOld: "ALL_OLD"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.DeleteItem {
    public enum ConditionalOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.DeleteItem {
    public enum ReturnValues: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case allOld
        case updatedOld
        case allNew
        case updatedNew
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.DeleteItem {
    public enum ReturnConsumedCapacity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexes
        case total
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.DeleteItem {
    public enum ReturnItemCollectionMetrics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case size
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.DeleteItem {
    public enum ReturnValuesOnConditionCheckFailure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allOld
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.ExecuteStatement.ReturnConsumedCapacity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEXES": .indexes
            case "TOTAL": .total
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexes: "INDEXES"
        case .total: "TOTAL"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.ExecuteStatement.ReturnValuesOnConditionCheckFailure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_OLD": .allOld
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allOld: "ALL_OLD"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.ExecuteStatement {
    public enum ReturnConsumedCapacity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexes
        case total
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.ExecuteStatement {
    public enum ReturnValuesOnConditionCheckFailure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allOld
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.ExecuteTransaction.ReturnConsumedCapacity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEXES": .indexes
            case "TOTAL": .total
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexes: "INDEXES"
        case .total: "TOTAL"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.ExecuteTransaction {
    public enum ReturnConsumedCapacity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexes
        case total
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.ExportTableToPointInTime.S3SseAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "KMS": .kms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .kms: "KMS"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.ExportTableToPointInTime.ExportFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DYNAMODB_JSON": .dynamodbJson
            case "ION": .ion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dynamodbJson: "DYNAMODB_JSON"
        case .ion: "ION"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.ExportTableToPointInTime.ExportType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FULL_EXPORT": .fullExport
            case "INCREMENTAL_EXPORT": .incrementalExport
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullExport: "FULL_EXPORT"
        case .incrementalExport: "INCREMENTAL_EXPORT"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.ExportTableToPointInTime {
    public enum S3SseAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case kms
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.ExportTableToPointInTime {
    public enum ExportFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dynamodbJson
        case ion
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.ExportTableToPointInTime {
    public enum ExportType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullExport
        case incrementalExport
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.GetItem.ReturnConsumedCapacity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEXES": .indexes
            case "TOTAL": .total
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexes: "INDEXES"
        case .total: "TOTAL"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.GetItem {
    public enum ReturnConsumedCapacity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexes
        case total
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.ImportTable.InputFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DYNAMODB_JSON": .dynamodbJson
            case "ION": .ion
            case "CSV": .csv
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dynamodbJson: "DYNAMODB_JSON"
        case .ion: "ION"
        case .csv: "CSV"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.ImportTable.InputCompressionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GZIP": .gzip
            case "ZSTD": .zstd
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "GZIP"
        case .zstd: "ZSTD"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.ImportTable {
    public enum InputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dynamodbJson
        case ion
        case csv
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.ImportTable {
    public enum InputCompressionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case zstd
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.ListBackups.BackupType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "USER": .user
            case "SYSTEM": .system
            case "AWS_BACKUP": .awsBackup
            case "ALL": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "USER"
        case .system: "SYSTEM"
        case .awsBackup: "AWS_BACKUP"
        case .all: "ALL"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.ListBackups {
    public enum BackupType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case system
        case awsBackup
        case all
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.PutItem.ReturnValues {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "ALL_OLD": .allOld
            case "UPDATED_OLD": .updatedOld
            case "ALL_NEW": .allNew
            case "UPDATED_NEW": .updatedNew
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .allOld: "ALL_OLD"
        case .updatedOld: "UPDATED_OLD"
        case .allNew: "ALL_NEW"
        case .updatedNew: "UPDATED_NEW"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.PutItem.ReturnConsumedCapacity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEXES": .indexes
            case "TOTAL": .total
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexes: "INDEXES"
        case .total: "TOTAL"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.PutItem.ReturnItemCollectionMetrics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SIZE": .size
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .size: "SIZE"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.PutItem.ConditionalOperator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AND": .and
            case "OR": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "AND"
        case .or: "OR"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.PutItem.ReturnValuesOnConditionCheckFailure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_OLD": .allOld
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allOld: "ALL_OLD"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.PutItem {
    public enum ReturnValues: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case allOld
        case updatedOld
        case allNew
        case updatedNew
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.PutItem {
    public enum ReturnConsumedCapacity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexes
        case total
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.PutItem {
    public enum ReturnItemCollectionMetrics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case size
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.PutItem {
    public enum ConditionalOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.PutItem {
    public enum ReturnValuesOnConditionCheckFailure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allOld
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.Query.Select {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_ATTRIBUTES": .allAttributes
            case "ALL_PROJECTED_ATTRIBUTES": .allProjectedAttributes
            case "SPECIFIC_ATTRIBUTES": .specificAttributes
            case "COUNT": .count
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allAttributes: "ALL_ATTRIBUTES"
        case .allProjectedAttributes: "ALL_PROJECTED_ATTRIBUTES"
        case .specificAttributes: "SPECIFIC_ATTRIBUTES"
        case .count: "COUNT"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.Query.ConditionalOperator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AND": .and
            case "OR": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "AND"
        case .or: "OR"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.Query.ReturnConsumedCapacity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEXES": .indexes
            case "TOTAL": .total
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexes: "INDEXES"
        case .total: "TOTAL"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.Query {
    public enum Select: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allAttributes
        case allProjectedAttributes
        case specificAttributes
        case count
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.Query {
    public enum ConditionalOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.Query {
    public enum ReturnConsumedCapacity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexes
        case total
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.RestoreTableFromBackup.BillingModeOverride {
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

extension AmazonDynamoDBContracts.API.Request.RestoreTableFromBackup {
    public enum BillingModeOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioned
        case payPerRequest
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.RestoreTableToPointInTime.BillingModeOverride {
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

extension AmazonDynamoDBContracts.API.Request.RestoreTableToPointInTime {
    public enum BillingModeOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioned
        case payPerRequest
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.Scan.Select {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_ATTRIBUTES": .allAttributes
            case "ALL_PROJECTED_ATTRIBUTES": .allProjectedAttributes
            case "SPECIFIC_ATTRIBUTES": .specificAttributes
            case "COUNT": .count
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allAttributes: "ALL_ATTRIBUTES"
        case .allProjectedAttributes: "ALL_PROJECTED_ATTRIBUTES"
        case .specificAttributes: "SPECIFIC_ATTRIBUTES"
        case .count: "COUNT"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.Scan.ConditionalOperator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AND": .and
            case "OR": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "AND"
        case .or: "OR"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.Scan.ReturnConsumedCapacity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEXES": .indexes
            case "TOTAL": .total
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexes: "INDEXES"
        case .total: "TOTAL"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.Scan {
    public enum Select: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allAttributes
        case allProjectedAttributes
        case specificAttributes
        case count
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.Scan {
    public enum ConditionalOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.Scan {
    public enum ReturnConsumedCapacity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexes
        case total
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.SearchVectors.ReturnConsumedCapacity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEXES": .indexes
            case "TOTAL": .total
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexes: "INDEXES"
        case .total: "TOTAL"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.SearchVectors {
    public enum ReturnConsumedCapacity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexes
        case total
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.StartBulkPutItems.PerformanceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "ACCELERATED": .accelerated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .accelerated: "ACCELERATED"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.StartBulkPutItems {
    public enum PerformanceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case accelerated
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.TransactGetItems.ReturnConsumedCapacity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEXES": .indexes
            case "TOTAL": .total
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexes: "INDEXES"
        case .total: "TOTAL"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.TransactGetItems {
    public enum ReturnConsumedCapacity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexes
        case total
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.TransactWriteItems.ReturnConsumedCapacity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEXES": .indexes
            case "TOTAL": .total
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexes: "INDEXES"
        case .total: "TOTAL"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.TransactWriteItems.ReturnItemCollectionMetrics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SIZE": .size
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .size: "SIZE"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.TransactWriteItems {
    public enum ReturnConsumedCapacity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexes
        case total
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.TransactWriteItems {
    public enum ReturnItemCollectionMetrics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case size
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.UpdateContributorInsights.ContributorInsightsAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLE": .enable
            case "DISABLE": .disable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enable: "ENABLE"
        case .disable: "DISABLE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.UpdateContributorInsights.ContributorInsightsMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCESSED_AND_THROTTLED_KEYS": .accessedAndThrottledKeys
            case "THROTTLED_KEYS": .throttledKeys
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessedAndThrottledKeys: "ACCESSED_AND_THROTTLED_KEYS"
        case .throttledKeys: "THROTTLED_KEYS"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.UpdateContributorInsights {
    public enum ContributorInsightsAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enable
        case disable
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.UpdateContributorInsights {
    public enum ContributorInsightsMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessedAndThrottledKeys
        case throttledKeys
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.UpdateGlobalTableSettings.GlobalTableBillingMode {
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

extension AmazonDynamoDBContracts.API.Request.UpdateGlobalTableSettings {
    public enum GlobalTableBillingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioned
        case payPerRequest
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.UpdateItem.ConditionalOperator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AND": .and
            case "OR": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "AND"
        case .or: "OR"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.UpdateItem.ReturnValues {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "ALL_OLD": .allOld
            case "UPDATED_OLD": .updatedOld
            case "ALL_NEW": .allNew
            case "UPDATED_NEW": .updatedNew
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .allOld: "ALL_OLD"
        case .updatedOld: "UPDATED_OLD"
        case .allNew: "ALL_NEW"
        case .updatedNew: "UPDATED_NEW"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.UpdateItem.ReturnConsumedCapacity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEXES": .indexes
            case "TOTAL": .total
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexes: "INDEXES"
        case .total: "TOTAL"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.UpdateItem.ReturnItemCollectionMetrics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SIZE": .size
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .size: "SIZE"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.UpdateItem.ReturnValuesOnConditionCheckFailure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_OLD": .allOld
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allOld: "ALL_OLD"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.UpdateItem {
    public enum ConditionalOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.UpdateItem {
    public enum ReturnValues: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case allOld
        case updatedOld
        case allNew
        case updatedNew
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.UpdateItem {
    public enum ReturnConsumedCapacity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexes
        case total
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.UpdateItem {
    public enum ReturnItemCollectionMetrics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case size
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.UpdateItem {
    public enum ReturnValuesOnConditionCheckFailure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allOld
        case none
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.UpdateTable.BillingMode {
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

extension AmazonDynamoDBContracts.API.Request.UpdateTable.TableClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "STANDARD_INFREQUENT_ACCESS": .standardInfrequentAccess
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .standardInfrequentAccess: "STANDARD_INFREQUENT_ACCESS"
        case .other(let value): value
        }
    }
}

extension AmazonDynamoDBContracts.API.Request.UpdateTable.MultiRegionConsistency {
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

extension AmazonDynamoDBContracts.API.Request.UpdateTable.GlobalTableSettingsReplicationMode {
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

extension AmazonDynamoDBContracts.API.Request.UpdateTable {
    public enum BillingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioned
        case payPerRequest
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.UpdateTable {
    public enum TableClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case standardInfrequentAccess
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.UpdateTable {
    public enum MultiRegionConsistency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eventual
        case strong
        case other(String)
    }
}

extension AmazonDynamoDBContracts.API.Request.UpdateTable {
    public enum GlobalTableSettingsReplicationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case enabledWithOverrides
        case other(String)
    }
}
