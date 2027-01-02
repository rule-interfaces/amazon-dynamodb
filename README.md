# amazon-dynamodb

An unofficial interface for the Amazon API. Not affiliated with or endorsed by Amazon.

Amazon DynamoDB's API as typed Swift, generated from Amazon's own model

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-dynamodb", branch: "main")`
- `.product(name: "Amazon DynamoDB", package: "amazon-dynamodb")`
- `.product(name: "Amazon DynamoDB HTTP Client", package: "amazon-dynamodb")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon DynamoDB Test Support", package: "amazon-dynamodb")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

`swift run --traits Generator "Amazon DynamoDB Generator" generate` writes the description and the code again, and `coverage` in the place of `generate` lists what is missing.

`Amazon.DynamoDB.client(credential:region:now:over:)` signs each call. The region `local` is DynamoDB on this machine, at `http://localhost:8000`.

A refusal holds Amazon's code and message, the request's id, and what Amazon adds to it: the item a failed condition found, the reason of each item of a cancelled transaction, and what was throttled.

## Products

- `Amazon DynamoDB` (library)
- `Amazon DynamoDB HTTP Client` (library)
- `Amazon DynamoDB Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Amazon_DynamoDB

- `Amazon.DynamoDB.API` (typealias)
- `Amazon.DynamoDB.Path` (struct)
- `AmazonDynamoDBContracts` (enum)
- `AmazonDynamoDBContracts.API` (struct)
- `AmazonDynamoDBContracts.API.Interface` (protocol)
- `AmazonDynamoDBContracts.API.Request` (enum)
- `AmazonDynamoDBContracts.API.Request.BatchExecuteStatement` (struct)
- `AmazonDynamoDBContracts.API.Request.BatchExecuteStatement.ReturnConsumedCapacity` (enum)
- `AmazonDynamoDBContracts.API.Request.BatchGetItem` (struct)
- `AmazonDynamoDBContracts.API.Request.BatchGetItem.ReturnConsumedCapacity` (enum)
- `AmazonDynamoDBContracts.API.Request.BatchWriteItem` (struct)
- `AmazonDynamoDBContracts.API.Request.BatchWriteItem.ReturnConsumedCapacity` (enum)
- `AmazonDynamoDBContracts.API.Request.BatchWriteItem.ReturnItemCollectionMetrics` (enum)
- `AmazonDynamoDBContracts.API.Request.CancelBulkOperation` (struct)
- `AmazonDynamoDBContracts.API.Request.CreateBackup` (struct)
- `AmazonDynamoDBContracts.API.Request.CreateGlobalTable` (struct)
- `AmazonDynamoDBContracts.API.Request.CreateTable` (struct)
- `AmazonDynamoDBContracts.API.Request.CreateTable.BillingMode` (enum)
- `AmazonDynamoDBContracts.API.Request.CreateTable.GlobalTableSettingsReplicationMode` (enum)
- `AmazonDynamoDBContracts.API.Request.CreateTable.TableClass` (enum)
- `AmazonDynamoDBContracts.API.Request.DeleteBackup` (struct)
- `AmazonDynamoDBContracts.API.Request.DeleteItem` (struct)
- `AmazonDynamoDBContracts.API.Request.DeleteItem.ConditionalOperator` (enum)
- `AmazonDynamoDBContracts.API.Request.DeleteItem.ReturnConsumedCapacity` (enum)
- `AmazonDynamoDBContracts.API.Request.DeleteItem.ReturnItemCollectionMetrics` (enum)
- `AmazonDynamoDBContracts.API.Request.DeleteItem.ReturnValues` (enum)
- `AmazonDynamoDBContracts.API.Request.DeleteItem.ReturnValuesOnConditionCheckFailure` (enum)
- `AmazonDynamoDBContracts.API.Request.DeleteResourcePolicy` (struct)
- `AmazonDynamoDBContracts.API.Request.DeleteTable` (struct)
- `AmazonDynamoDBContracts.API.Request.DescribeBackup` (struct)
- `AmazonDynamoDBContracts.API.Request.DescribeBulkOperation` (struct)
- `AmazonDynamoDBContracts.API.Request.DescribeContinuousBackups` (struct)
- `AmazonDynamoDBContracts.API.Request.DescribeContributorInsights` (struct)
- `AmazonDynamoDBContracts.API.Request.DescribeEndpoints` (struct)
- `AmazonDynamoDBContracts.API.Request.DescribeExport` (struct)
- `AmazonDynamoDBContracts.API.Request.DescribeGlobalTable` (struct)
- `AmazonDynamoDBContracts.API.Request.DescribeGlobalTableSettings` (struct)
- `AmazonDynamoDBContracts.API.Request.DescribeImport` (struct)
- `AmazonDynamoDBContracts.API.Request.DescribeKinesisStreamingDestination` (struct)
- `AmazonDynamoDBContracts.API.Request.DescribeLimits` (struct)
- `AmazonDynamoDBContracts.API.Request.DescribeTable` (struct)
- `AmazonDynamoDBContracts.API.Request.DescribeTableReplicaAutoScaling` (struct)
- `AmazonDynamoDBContracts.API.Request.DescribeTimeToLive` (struct)
- `AmazonDynamoDBContracts.API.Request.DisableKinesisStreamingDestination` (struct)
- `AmazonDynamoDBContracts.API.Request.EnableKinesisStreamingDestination` (struct)
- `AmazonDynamoDBContracts.API.Request.ExecuteStatement` (struct)
- `AmazonDynamoDBContracts.API.Request.ExecuteStatement.ReturnConsumedCapacity` (enum)
- `AmazonDynamoDBContracts.API.Request.ExecuteStatement.ReturnValuesOnConditionCheckFailure` (enum)
- `AmazonDynamoDBContracts.API.Request.ExecuteTransaction` (struct)
- `AmazonDynamoDBContracts.API.Request.ExecuteTransaction.ReturnConsumedCapacity` (enum)
- `AmazonDynamoDBContracts.API.Request.ExportTableToPointInTime` (struct)
- `AmazonDynamoDBContracts.API.Request.ExportTableToPointInTime.ExportFormat` (enum)
- `AmazonDynamoDBContracts.API.Request.ExportTableToPointInTime.ExportType` (enum)
- `AmazonDynamoDBContracts.API.Request.ExportTableToPointInTime.S3SseAlgorithm` (enum)
- `AmazonDynamoDBContracts.API.Request.GetItem` (struct)
- `AmazonDynamoDBContracts.API.Request.GetItem.ReturnConsumedCapacity` (enum)
- `AmazonDynamoDBContracts.API.Request.GetResourcePolicy` (struct)
- `AmazonDynamoDBContracts.API.Request.ImportTable` (struct)
- `AmazonDynamoDBContracts.API.Request.ImportTable.InputCompressionType` (enum)
- `AmazonDynamoDBContracts.API.Request.ImportTable.InputFormat` (enum)
- `AmazonDynamoDBContracts.API.Request.ListBackups` (struct)
- `AmazonDynamoDBContracts.API.Request.ListBackups.BackupType` (enum)
- `AmazonDynamoDBContracts.API.Request.ListBulkOperations` (struct)
- `AmazonDynamoDBContracts.API.Request.ListContributorInsights` (struct)
- `AmazonDynamoDBContracts.API.Request.ListExports` (struct)
- `AmazonDynamoDBContracts.API.Request.ListGlobalTables` (struct)
- `AmazonDynamoDBContracts.API.Request.ListImports` (struct)
- `AmazonDynamoDBContracts.API.Request.ListTables` (struct)
- `AmazonDynamoDBContracts.API.Request.ListTagsOfResource` (struct)
- `AmazonDynamoDBContracts.API.Request.PutItem` (struct)
- `AmazonDynamoDBContracts.API.Request.PutItem.ConditionalOperator` (enum)
- `AmazonDynamoDBContracts.API.Request.PutItem.ReturnConsumedCapacity` (enum)
- `AmazonDynamoDBContracts.API.Request.PutItem.ReturnItemCollectionMetrics` (enum)
- `AmazonDynamoDBContracts.API.Request.PutItem.ReturnValues` (enum)
- `AmazonDynamoDBContracts.API.Request.PutItem.ReturnValuesOnConditionCheckFailure` (enum)
- `AmazonDynamoDBContracts.API.Request.PutResourcePolicy` (struct)
- `AmazonDynamoDBContracts.API.Request.Query` (struct)
- `AmazonDynamoDBContracts.API.Request.Query.ConditionalOperator` (enum)
- `AmazonDynamoDBContracts.API.Request.Query.ReturnConsumedCapacity` (enum)
- `AmazonDynamoDBContracts.API.Request.Query.Select` (enum)
- `AmazonDynamoDBContracts.API.Request.RestoreTableFromBackup` (struct)
- `AmazonDynamoDBContracts.API.Request.RestoreTableFromBackup.BillingModeOverride` (enum)
- `AmazonDynamoDBContracts.API.Request.RestoreTableToPointInTime` (struct)
- `AmazonDynamoDBContracts.API.Request.RestoreTableToPointInTime.BillingModeOverride` (enum)
- `AmazonDynamoDBContracts.API.Request.Scan` (struct)
- `AmazonDynamoDBContracts.API.Request.Scan.ConditionalOperator` (enum)
- `AmazonDynamoDBContracts.API.Request.Scan.ReturnConsumedCapacity` (enum)
- `AmazonDynamoDBContracts.API.Request.Scan.Select` (enum)
- `AmazonDynamoDBContracts.API.Request.SearchVectors` (struct)
- `AmazonDynamoDBContracts.API.Request.SearchVectors.ReturnConsumedCapacity` (enum)
- `AmazonDynamoDBContracts.API.Request.StartBulkPutItems` (struct)
- `AmazonDynamoDBContracts.API.Request.StartBulkPutItems.PerformanceTier` (enum)
- `AmazonDynamoDBContracts.API.Request.TagResource` (struct)
- `AmazonDynamoDBContracts.API.Request.TransactGetItems` (struct)
- `AmazonDynamoDBContracts.API.Request.TransactGetItems.ReturnConsumedCapacity` (enum)
- `AmazonDynamoDBContracts.API.Request.TransactWriteItems` (struct)
- `AmazonDynamoDBContracts.API.Request.TransactWriteItems.ReturnConsumedCapacity` (enum)
- `AmazonDynamoDBContracts.API.Request.TransactWriteItems.ReturnItemCollectionMetrics` (enum)
- `AmazonDynamoDBContracts.API.Request.UntagResource` (struct)
- `AmazonDynamoDBContracts.API.Request.UpdateContinuousBackups` (struct)
- `AmazonDynamoDBContracts.API.Request.UpdateContributorInsights` (struct)
- `AmazonDynamoDBContracts.API.Request.UpdateContributorInsights.ContributorInsightsAction` (enum)
- `AmazonDynamoDBContracts.API.Request.UpdateContributorInsights.ContributorInsightsMode` (enum)
- `AmazonDynamoDBContracts.API.Request.UpdateGlobalTable` (struct)
- `AmazonDynamoDBContracts.API.Request.UpdateGlobalTableSettings` (struct)
- `AmazonDynamoDBContracts.API.Request.UpdateGlobalTableSettings.GlobalTableBillingMode` (enum)
- `AmazonDynamoDBContracts.API.Request.UpdateItem` (struct)
- `AmazonDynamoDBContracts.API.Request.UpdateItem.ConditionalOperator` (enum)
- `AmazonDynamoDBContracts.API.Request.UpdateItem.ReturnConsumedCapacity` (enum)
- `AmazonDynamoDBContracts.API.Request.UpdateItem.ReturnItemCollectionMetrics` (enum)
- `AmazonDynamoDBContracts.API.Request.UpdateItem.ReturnValues` (enum)
- `AmazonDynamoDBContracts.API.Request.UpdateItem.ReturnValuesOnConditionCheckFailure` (enum)
- `AmazonDynamoDBContracts.API.Request.UpdateKinesisStreamingDestination` (struct)
- `AmazonDynamoDBContracts.API.Request.UpdateTable` (struct)
- `AmazonDynamoDBContracts.API.Request.UpdateTable.BillingMode` (enum)
- `AmazonDynamoDBContracts.API.Request.UpdateTable.GlobalTableSettingsReplicationMode` (enum)
- `AmazonDynamoDBContracts.API.Request.UpdateTable.MultiRegionConsistency` (enum)
- `AmazonDynamoDBContracts.API.Request.UpdateTable.TableClass` (enum)
- `AmazonDynamoDBContracts.API.Request.UpdateTableReplicaAutoScaling` (struct)
- `AmazonDynamoDBContracts.API.Request.UpdateTimeToLive` (struct)

### Amazon_DynamoDB_Test_Support

- `AmazonDynamoDBContracts.API.Laws` (enum)

### Amazon_DynamoDB_Types

- `Amazon.DynamoDB` (enum)
- `Amazon.DynamoDB.Alternatives` (struct)
- `Amazon.DynamoDB.Alternatives.Buffer` (typealias)
- `Amazon.DynamoDB.Alternatives.Failure` (typealias)
- `Amazon.DynamoDB.Alternatives.Input` (typealias)
- `Amazon.DynamoDB.ArchivalSummary` (struct)
- `Amazon.DynamoDB.AttributeDefinition` (struct)
- `Amazon.DynamoDB.AttributeDefinition.AttributeType` (enum)
- `Amazon.DynamoDB.AttributeValue` (enum)
- `Amazon.DynamoDB.AttributeValueUpdate` (struct)
- `Amazon.DynamoDB.AttributeValueUpdate.Action` (enum)
- `Amazon.DynamoDB.AutoScalingPolicyDescription` (struct)
- `Amazon.DynamoDB.AutoScalingPolicyUpdate` (struct)
- `Amazon.DynamoDB.AutoScalingSettingsDescription` (struct)
- `Amazon.DynamoDB.AutoScalingSettingsUpdate` (struct)
- `Amazon.DynamoDB.AutoScalingTargetTrackingScalingPolicyConfigurationDescription` (struct)
- `Amazon.DynamoDB.AutoScalingTargetTrackingScalingPolicyConfigurationUpdate` (struct)
- `Amazon.DynamoDB.BackupDescription` (struct)
- `Amazon.DynamoDB.BackupDetails` (struct)
- `Amazon.DynamoDB.BackupDetails.BackupStatus` (enum)
- `Amazon.DynamoDB.BackupDetails.BackupType` (enum)
- `Amazon.DynamoDB.BackupSummary` (struct)
- `Amazon.DynamoDB.BackupSummary.BackupStatus` (enum)
- `Amazon.DynamoDB.BackupSummary.BackupType` (enum)
- `Amazon.DynamoDB.BatchExecuteStatementOutput` (struct)
- `Amazon.DynamoDB.BatchGetItemOutput` (struct)
- `Amazon.DynamoDB.BatchStatementError` (struct)
- `Amazon.DynamoDB.BatchStatementError.Code` (enum)
- `Amazon.DynamoDB.BatchStatementRequest` (struct)
- `Amazon.DynamoDB.BatchStatementRequest.ReturnValuesOnConditionCheckFailure` (enum)
- `Amazon.DynamoDB.BatchStatementResponse` (struct)
- `Amazon.DynamoDB.BatchWriteItemOutput` (struct)
- `Amazon.DynamoDB.BillingModeSummary` (struct)
- `Amazon.DynamoDB.BillingModeSummary.BillingMode` (enum)
- `Amazon.DynamoDB.BulkOperationBytes` (struct)
- `Amazon.DynamoDB.BulkOperationDescription` (struct)
- `Amazon.DynamoDB.BulkOperationDescription.BulkOperationStatus` (enum)
- `Amazon.DynamoDB.BulkOperationDescription.PerformanceTier` (enum)
- `Amazon.DynamoDB.BulkOperationSummary` (struct)
- `Amazon.DynamoDB.BulkOperationSummary.BulkOperationStatus` (enum)
- `Amazon.DynamoDB.BulkOperationTableDetail` (struct)
- `Amazon.DynamoDB.BulkOperationUsage` (struct)
- `Amazon.DynamoDB.BulkOperationVectorBytes` (struct)
- `Amazon.DynamoDB.CancelBulkOperationOutput` (struct)
- `Amazon.DynamoDB.CancelBulkOperationOutput.BulkOperationStatus` (enum)
- `Amazon.DynamoDB.Capacity` (struct)
- `Amazon.DynamoDB.Condition` (struct)
- `Amazon.DynamoDB.Condition.ComparisonOperator` (enum)
- `Amazon.DynamoDB.ConditionCheck` (struct)
- `Amazon.DynamoDB.ConditionCheck.ReturnValuesOnConditionCheckFailure` (enum)
- `Amazon.DynamoDB.ConsumedCapacity` (struct)
- `Amazon.DynamoDB.ContinuousBackupsDescription` (struct)
- `Amazon.DynamoDB.ContinuousBackupsDescription.ContinuousBackupsStatus` (enum)
- `Amazon.DynamoDB.ContributorInsightsSummary` (struct)
- `Amazon.DynamoDB.ContributorInsightsSummary.ContributorInsightsMode` (enum)
- `Amazon.DynamoDB.ContributorInsightsSummary.ContributorInsightsStatus` (enum)
- `Amazon.DynamoDB.CreateBackupOutput` (struct)
- `Amazon.DynamoDB.CreateGlobalSecondaryIndexAction` (struct)
- `Amazon.DynamoDB.CreateGlobalTableOutput` (struct)
- `Amazon.DynamoDB.CreateGlobalTableWitnessGroupMemberAction` (struct)
- `Amazon.DynamoDB.CreateReplicaAction` (struct)
- `Amazon.DynamoDB.CreateReplicationGroupMemberAction` (struct)
- `Amazon.DynamoDB.CreateReplicationGroupMemberAction.TableClassOverride` (enum)
- `Amazon.DynamoDB.CreateTableOutput` (struct)
- `Amazon.DynamoDB.CreateVectorIndexAction` (struct)
- `Amazon.DynamoDB.CreateVectorIndexAction.DistanceFunction` (enum)
- `Amazon.DynamoDB.CsvOptions` (struct)
- `Amazon.DynamoDB.Delete` (struct)
- `Amazon.DynamoDB.Delete.ReturnValuesOnConditionCheckFailure` (enum)
- `Amazon.DynamoDB.DeleteBackupOutput` (struct)
- `Amazon.DynamoDB.DeleteGlobalSecondaryIndexAction` (struct)
- `Amazon.DynamoDB.DeleteGlobalTableWitnessGroupMemberAction` (struct)
- `Amazon.DynamoDB.DeleteItemOutput` (struct)
- `Amazon.DynamoDB.DeleteReplicaAction` (struct)
- `Amazon.DynamoDB.DeleteReplicationGroupMemberAction` (struct)
- `Amazon.DynamoDB.DeleteRequest` (struct)
- `Amazon.DynamoDB.DeleteResourcePolicyOutput` (struct)
- `Amazon.DynamoDB.DeleteTableOutput` (struct)
- `Amazon.DynamoDB.DeleteVectorIndexAction` (struct)
- `Amazon.DynamoDB.DescribeBackupOutput` (struct)
- `Amazon.DynamoDB.DescribeBulkOperationOutput` (struct)
- `Amazon.DynamoDB.DescribeContinuousBackupsOutput` (struct)
- `Amazon.DynamoDB.DescribeContributorInsightsOutput` (struct)
- `Amazon.DynamoDB.DescribeContributorInsightsOutput.ContributorInsightsMode` (enum)
- `Amazon.DynamoDB.DescribeContributorInsightsOutput.ContributorInsightsStatus` (enum)
- `Amazon.DynamoDB.DescribeEndpointsResponse` (struct)
- `Amazon.DynamoDB.DescribeExportOutput` (struct)
- `Amazon.DynamoDB.DescribeGlobalTableOutput` (struct)
- `Amazon.DynamoDB.DescribeGlobalTableSettingsOutput` (struct)
- `Amazon.DynamoDB.DescribeImportOutput` (struct)
- `Amazon.DynamoDB.DescribeKinesisStreamingDestinationOutput` (struct)
- `Amazon.DynamoDB.DescribeLimitsOutput` (struct)
- `Amazon.DynamoDB.DescribeTableOutput` (struct)
- `Amazon.DynamoDB.DescribeTableReplicaAutoScalingOutput` (struct)
- `Amazon.DynamoDB.DescribeTimeToLiveOutput` (struct)
- `Amazon.DynamoDB.DisassociateReplicationGroupMemberAction` (struct)
- `Amazon.DynamoDB.DisassociateReplicationGroupMemberAction.DisassociationMode` (enum)
- `Amazon.DynamoDB.EnableKinesisStreamingConfiguration` (struct)
- `Amazon.DynamoDB.EnableKinesisStreamingConfiguration.ApproximateCreationDateTimePrecision` (enum)
- `Amazon.DynamoDB.Endpoint` (struct)
- `Amazon.DynamoDB.ExecuteStatementOutput` (struct)
- `Amazon.DynamoDB.ExecuteTransactionOutput` (struct)
- `Amazon.DynamoDB.ExpectedAttributeValue` (struct)
- `Amazon.DynamoDB.ExpectedAttributeValue.ComparisonOperator` (enum)
- `Amazon.DynamoDB.ExportDescription` (struct)
- `Amazon.DynamoDB.ExportDescription.ExportFormat` (enum)
- `Amazon.DynamoDB.ExportDescription.ExportStatus` (enum)
- `Amazon.DynamoDB.ExportDescription.ExportType` (enum)
- `Amazon.DynamoDB.ExportDescription.S3SseAlgorithm` (enum)
- `Amazon.DynamoDB.ExportSummary` (struct)
- `Amazon.DynamoDB.ExportSummary.ExportStatus` (enum)
- `Amazon.DynamoDB.ExportSummary.ExportType` (enum)
- `Amazon.DynamoDB.ExportTableToPointInTimeOutput` (struct)
- `Amazon.DynamoDB.Failure` (enum)
- `Amazon.DynamoDB.Failure.Cancellation` (enum)
- `Amazon.DynamoDB.Failure.Cancellation.Reason` (struct)
- `Amazon.DynamoDB.Failure.Reason` (struct)
- `Amazon.DynamoDB.Failure.Refusal` (struct)
- `Amazon.DynamoDB.Failure.Refusal.Body` (typealias)
- `Amazon.DynamoDB.Failure.Refusal.Buffer` (typealias)
- `Amazon.DynamoDB.Failure.Refusal.Failure` (typealias)
- `Amazon.DynamoDB.Failure.Refusal.Input` (typealias)
- `Amazon.DynamoDB.Failure.Refusal.Output` (typealias)
- `Amazon.DynamoDB.Failure.Throttling` (enum)
- `Amazon.DynamoDB.Failure.Throttling.Reason` (struct)
- `Amazon.DynamoDB.FailureException` (struct)
- `Amazon.DynamoDB.FilterSpecification` (struct)
- `Amazon.DynamoDB.Get` (struct)
- `Amazon.DynamoDB.GetItemOutput` (struct)
- `Amazon.DynamoDB.GetResourcePolicyOutput` (struct)
- `Amazon.DynamoDB.GlobalSecondaryIndex` (struct)
- `Amazon.DynamoDB.GlobalSecondaryIndexAutoScalingUpdate` (struct)
- `Amazon.DynamoDB.GlobalSecondaryIndexDescription` (struct)
- `Amazon.DynamoDB.GlobalSecondaryIndexDescription.IndexStatus` (enum)
- `Amazon.DynamoDB.GlobalSecondaryIndexInfo` (struct)
- `Amazon.DynamoDB.GlobalSecondaryIndexUpdate` (struct)
- `Amazon.DynamoDB.GlobalSecondaryIndexWarmThroughputDescription` (struct)
- `Amazon.DynamoDB.GlobalSecondaryIndexWarmThroughputDescription.Status` (enum)
- `Amazon.DynamoDB.GlobalTable` (struct)
- `Amazon.DynamoDB.GlobalTableDescription` (struct)
- `Amazon.DynamoDB.GlobalTableDescription.GlobalTableStatus` (enum)
- `Amazon.DynamoDB.GlobalTableGlobalSecondaryIndexSettingsUpdate` (struct)
- `Amazon.DynamoDB.GlobalTableWitnessDescription` (struct)
- `Amazon.DynamoDB.GlobalTableWitnessDescription.WitnessStatus` (enum)
- `Amazon.DynamoDB.GlobalTableWitnessGroupUpdate` (struct)
- `Amazon.DynamoDB.ImportSummary` (struct)
- `Amazon.DynamoDB.ImportSummary.ImportStatus` (enum)
- `Amazon.DynamoDB.ImportSummary.InputFormat` (enum)
- `Amazon.DynamoDB.ImportTableDescription` (struct)
- `Amazon.DynamoDB.ImportTableDescription.ImportStatus` (enum)
- `Amazon.DynamoDB.ImportTableDescription.InputCompressionType` (enum)
- `Amazon.DynamoDB.ImportTableDescription.InputFormat` (enum)
- `Amazon.DynamoDB.ImportTableOutput` (struct)
- `Amazon.DynamoDB.IncrementalExportSpecification` (struct)
- `Amazon.DynamoDB.IncrementalExportSpecification.ExportViewType` (enum)
- `Amazon.DynamoDB.InputFormatOptions` (struct)
- `Amazon.DynamoDB.InputS3Configuration` (struct)
- `Amazon.DynamoDB.InputS3Configuration.InputCompressionType` (enum)
- `Amazon.DynamoDB.InputS3Configuration.InputFormat` (enum)
- `Amazon.DynamoDB.ItemCollectionMetrics` (struct)
- `Amazon.DynamoDB.ItemResponse` (struct)
- `Amazon.DynamoDB.KeySchemaElement` (struct)
- `Amazon.DynamoDB.KeySchemaElement.KeyType` (enum)
- `Amazon.DynamoDB.KeysAndAttributes` (struct)
- `Amazon.DynamoDB.KinesisDataStreamDestination` (struct)
- `Amazon.DynamoDB.KinesisDataStreamDestination.ApproximateCreationDateTimePrecision` (enum)
- `Amazon.DynamoDB.KinesisDataStreamDestination.DestinationStatus` (enum)
- `Amazon.DynamoDB.KinesisStreamingDestinationOutput` (struct)
- `Amazon.DynamoDB.KinesisStreamingDestinationOutput.DestinationStatus` (enum)
- `Amazon.DynamoDB.ListBackupsOutput` (struct)
- `Amazon.DynamoDB.ListBulkOperationsOutput` (struct)
- `Amazon.DynamoDB.ListContributorInsightsOutput` (struct)
- `Amazon.DynamoDB.ListExportsOutput` (struct)
- `Amazon.DynamoDB.ListGlobalTablesOutput` (struct)
- `Amazon.DynamoDB.ListImportsOutput` (struct)
- `Amazon.DynamoDB.ListTablesOutput` (struct)
- `Amazon.DynamoDB.ListTagsOfResourceOutput` (struct)
- `Amazon.DynamoDB.LocalSecondaryIndex` (struct)
- `Amazon.DynamoDB.LocalSecondaryIndexDescription` (struct)
- `Amazon.DynamoDB.LocalSecondaryIndexInfo` (struct)
- `Amazon.DynamoDB.OnDemandThroughput` (struct)
- `Amazon.DynamoDB.OnDemandThroughputOverride` (struct)
- `Amazon.DynamoDB.OutputS3Configuration` (struct)
- `Amazon.DynamoDB.OutputS3Configuration.OutputType` (enum)
- `Amazon.DynamoDB.OutputS3Configuration.S3SseAlgorithm` (enum)
- `Amazon.DynamoDB.ParameterizedStatement` (struct)
- `Amazon.DynamoDB.ParameterizedStatement.ReturnValuesOnConditionCheckFailure` (enum)
- `Amazon.DynamoDB.PointInTimeRecoveryDescription` (struct)
- `Amazon.DynamoDB.PointInTimeRecoveryDescription.PointInTimeRecoveryStatus` (enum)
- `Amazon.DynamoDB.PointInTimeRecoverySpecification` (struct)
- `Amazon.DynamoDB.Projection` (struct)
- `Amazon.DynamoDB.Projection.ProjectionType` (enum)
- `Amazon.DynamoDB.ProvisionedThroughput` (struct)
- `Amazon.DynamoDB.ProvisionedThroughputDescription` (struct)
- `Amazon.DynamoDB.ProvisionedThroughputOverride` (struct)
- `Amazon.DynamoDB.Put` (struct)
- `Amazon.DynamoDB.Put.ReturnValuesOnConditionCheckFailure` (enum)
- `Amazon.DynamoDB.PutItemOutput` (struct)
- `Amazon.DynamoDB.PutRequest` (struct)
- `Amazon.DynamoDB.PutResourcePolicyOutput` (struct)
- `Amazon.DynamoDB.QueryOutput` (struct)
- `Amazon.DynamoDB.Replica` (struct)
- `Amazon.DynamoDB.ReplicaAutoScalingDescription` (struct)
- `Amazon.DynamoDB.ReplicaAutoScalingDescription.ReplicaStatus` (enum)
- `Amazon.DynamoDB.ReplicaAutoScalingUpdate` (struct)
- `Amazon.DynamoDB.ReplicaDescription` (struct)
- `Amazon.DynamoDB.ReplicaDescription.GlobalTableSettingsReplicationMode` (enum)
- `Amazon.DynamoDB.ReplicaDescription.ReplicaStatus` (enum)
- `Amazon.DynamoDB.ReplicaGlobalSecondaryIndex` (struct)
- `Amazon.DynamoDB.ReplicaGlobalSecondaryIndexAutoScalingDescription` (struct)
- `Amazon.DynamoDB.ReplicaGlobalSecondaryIndexAutoScalingDescription.IndexStatus` (enum)
- `Amazon.DynamoDB.ReplicaGlobalSecondaryIndexAutoScalingUpdate` (struct)
- `Amazon.DynamoDB.ReplicaGlobalSecondaryIndexDescription` (struct)
- `Amazon.DynamoDB.ReplicaGlobalSecondaryIndexSettingsDescription` (struct)
- `Amazon.DynamoDB.ReplicaGlobalSecondaryIndexSettingsDescription.IndexStatus` (enum)
- `Amazon.DynamoDB.ReplicaGlobalSecondaryIndexSettingsUpdate` (struct)
- `Amazon.DynamoDB.ReplicaSettingsDescription` (struct)
- `Amazon.DynamoDB.ReplicaSettingsDescription.ReplicaStatus` (enum)
- `Amazon.DynamoDB.ReplicaSettingsUpdate` (struct)
- `Amazon.DynamoDB.ReplicaSettingsUpdate.ReplicaTableClass` (enum)
- `Amazon.DynamoDB.ReplicaUpdate` (struct)
- `Amazon.DynamoDB.ReplicationGroupUpdate` (struct)
- `Amazon.DynamoDB.RestoreSummary` (struct)
- `Amazon.DynamoDB.RestoreTableFromBackupOutput` (struct)
- `Amazon.DynamoDB.RestoreTableToPointInTimeOutput` (struct)
- `Amazon.DynamoDB.S3BucketSource` (struct)
- `Amazon.DynamoDB.SSEDescription` (struct)
- `Amazon.DynamoDB.SSEDescription.SSEType` (enum)
- `Amazon.DynamoDB.SSEDescription.Status` (enum)
- `Amazon.DynamoDB.SSESpecification` (struct)
- `Amazon.DynamoDB.SSESpecification.SSEType` (enum)
- `Amazon.DynamoDB.ScanOutput` (struct)
- `Amazon.DynamoDB.SearchResultItem` (struct)
- `Amazon.DynamoDB.SearchSchemaElement` (struct)
- `Amazon.DynamoDB.SearchSchemaElement.SearchSchemaElementType` (enum)
- `Amazon.DynamoDB.SearchVectorsOutput` (struct)
- `Amazon.DynamoDB.SourceTableDetails` (struct)
- `Amazon.DynamoDB.SourceTableDetails.BillingMode` (enum)
- `Amazon.DynamoDB.SourceTableFeatureDetails` (struct)
- `Amazon.DynamoDB.StartBulkPutItemsOutput` (struct)
- `Amazon.DynamoDB.StreamSpecification` (struct)
- `Amazon.DynamoDB.StreamSpecification.StreamViewType` (enum)
- `Amazon.DynamoDB.TableAutoScalingDescription` (struct)
- `Amazon.DynamoDB.TableAutoScalingDescription.TableStatus` (enum)
- `Amazon.DynamoDB.TableClassSummary` (struct)
- `Amazon.DynamoDB.TableClassSummary.TableClass` (enum)
- `Amazon.DynamoDB.TableCreationParameters` (struct)
- `Amazon.DynamoDB.TableCreationParameters.BillingMode` (enum)
- `Amazon.DynamoDB.TableDescription` (struct)
- `Amazon.DynamoDB.TableDescription.GlobalTableSettingsReplicationMode` (enum)
- `Amazon.DynamoDB.TableDescription.MultiRegionConsistency` (enum)
- `Amazon.DynamoDB.TableDescription.TableStatus` (enum)
- `Amazon.DynamoDB.TableWarmThroughputDescription` (struct)
- `Amazon.DynamoDB.TableWarmThroughputDescription.Status` (enum)
- `Amazon.DynamoDB.Tag` (struct)
- `Amazon.DynamoDB.TimeToLiveDescription` (struct)
- `Amazon.DynamoDB.TimeToLiveDescription.TimeToLiveStatus` (enum)
- `Amazon.DynamoDB.TimeToLiveSpecification` (struct)
- `Amazon.DynamoDB.TransactGetItem` (struct)
- `Amazon.DynamoDB.TransactGetItemsOutput` (struct)
- `Amazon.DynamoDB.TransactWriteItem` (struct)
- `Amazon.DynamoDB.TransactWriteItemsOutput` (struct)
- `Amazon.DynamoDB.Update` (struct)
- `Amazon.DynamoDB.Update.ReturnValuesOnConditionCheckFailure` (enum)
- `Amazon.DynamoDB.UpdateContinuousBackupsOutput` (struct)
- `Amazon.DynamoDB.UpdateContributorInsightsOutput` (struct)
- `Amazon.DynamoDB.UpdateContributorInsightsOutput.ContributorInsightsMode` (enum)
- `Amazon.DynamoDB.UpdateContributorInsightsOutput.ContributorInsightsStatus` (enum)
- `Amazon.DynamoDB.UpdateGlobalSecondaryIndexAction` (struct)
- `Amazon.DynamoDB.UpdateGlobalTableOutput` (struct)
- `Amazon.DynamoDB.UpdateGlobalTableSettingsOutput` (struct)
- `Amazon.DynamoDB.UpdateItemOutput` (struct)
- `Amazon.DynamoDB.UpdateKinesisStreamingConfiguration` (struct)
- `Amazon.DynamoDB.UpdateKinesisStreamingConfiguration.ApproximateCreationDateTimePrecision` (enum)
- `Amazon.DynamoDB.UpdateKinesisStreamingDestinationOutput` (struct)
- `Amazon.DynamoDB.UpdateKinesisStreamingDestinationOutput.DestinationStatus` (enum)
- `Amazon.DynamoDB.UpdateReplicationGroupMemberAction` (struct)
- `Amazon.DynamoDB.UpdateReplicationGroupMemberAction.TableClassOverride` (enum)
- `Amazon.DynamoDB.UpdateTableOutput` (struct)
- `Amazon.DynamoDB.UpdateTableReplicaAutoScalingOutput` (struct)
- `Amazon.DynamoDB.UpdateTimeToLiveOutput` (struct)
- `Amazon.DynamoDB.VectorAttributeDefinition` (struct)
- `Amazon.DynamoDB.VectorCapacity` (struct)
- `Amazon.DynamoDB.VectorIndex` (struct)
- `Amazon.DynamoDB.VectorIndex.DistanceFunction` (enum)
- `Amazon.DynamoDB.VectorIndexDescription` (struct)
- `Amazon.DynamoDB.VectorIndexDescription.DistanceFunction` (enum)
- `Amazon.DynamoDB.VectorIndexDescription.IndexStatus` (enum)
- `Amazon.DynamoDB.VectorIndexInfo` (struct)
- `Amazon.DynamoDB.VectorIndexInfo.DistanceFunction` (enum)
- `Amazon.DynamoDB.VectorIndexUpdate` (struct)
- `Amazon.DynamoDB.WarmThroughput` (struct)
- `Amazon.DynamoDB.WriteRequest` (struct)

## Operations

### `AmazonDynamoDBContracts.API`

- `batchExecuteStatement(_:)`: `POST /`
- `batchGetItem(_:)`: `POST /`
- `batchWriteItem(_:)`: `POST /`
- `cancelBulkOperation(_:)`: `POST /`
- `createBackup(_:)`: `POST /`
- `createGlobalTable(_:)`: `POST /`
- `createTable(_:)`: `POST /`
- `deleteBackup(_:)`: `POST /`
- `deleteItem(_:)`: `POST /`
- `deleteResourcePolicy(_:)`: `POST /`
- `deleteTable(_:)`: `POST /`
- `describeBackup(_:)`: `POST /`
- `describeBulkOperation(_:)`: `POST /`
- `describeContinuousBackups(_:)`: `POST /`
- `describeContributorInsights(_:)`: `POST /`
- `describeEndpoints(_:)`: `POST /`
- `describeExport(_:)`: `POST /`
- `describeGlobalTable(_:)`: `POST /`
- `describeGlobalTableSettings(_:)`: `POST /`
- `describeImport(_:)`: `POST /`
- `describeKinesisStreamingDestination(_:)`: `POST /`
- `describeLimits(_:)`: `POST /`
- `describeTable(_:)`: `POST /`
- `describeTableReplicaAutoScaling(_:)`: `POST /`
- `describeTimeToLive(_:)`: `POST /`
- `disableKinesisStreamingDestination(_:)`: `POST /`
- `enableKinesisStreamingDestination(_:)`: `POST /`
- `executeStatement(_:)`: `POST /`
- `executeTransaction(_:)`: `POST /`
- `exportTableToPointInTime(_:)`: `POST /`
- `getItem(_:)`: `POST /`
- `getResourcePolicy(_:)`: `POST /`
- `importTable(_:)`: `POST /`
- `listBackups(_:)`: `POST /`
- `listBulkOperations(_:)`: `POST /`
- `listContributorInsights(_:)`: `POST /`
- `listExports(_:)`: `POST /`
- `listGlobalTables(_:)`: `POST /`
- `listImports(_:)`: `POST /`
- `listTables(_:)`: `POST /`
- `listTagsOfResource(_:)`: `POST /`
- `putItem(_:)`: `POST /`
- `putResourcePolicy(_:)`: `POST /`
- `query(_:)`: `POST /`
- `restoreTableFromBackup(_:)`: `POST /`
- `restoreTableToPointInTime(_:)`: `POST /`
- `scan(_:)`: `POST /`
- `searchVectors(_:)`: `POST /`
- `startBulkPutItems(_:)`: `POST /`
- `tagResource(_:)`: `POST /`
- `transactGetItems(_:)`: `POST /`
- `transactWriteItems(_:)`: `POST /`
- `untagResource(_:)`: `POST /`
- `updateContinuousBackups(_:)`: `POST /`
- `updateContributorInsights(_:)`: `POST /`
- `updateGlobalTable(_:)`: `POST /`
- `updateGlobalTableSettings(_:)`: `POST /`
- `updateItem(_:)`: `POST /`
- `updateKinesisStreamingDestination(_:)`: `POST /`
- `updateTable(_:)`: `POST /`
- `updateTableReplicaAutoScaling(_:)`: `POST /`
- `updateTimeToLive(_:)`: `POST /`

## Laws

- `Amazon.DynamoDB.API.Laws.reads(_:)`

## Left out

- A `clientRequestToken` or `clientToken` made for you. Amazon's model calls it optional because its own SDKs make one; give a UUID, and the same one when the call is repeated.
- The addresses of Amazon's partition in China and of its isolated regions, and addresses that hold an account's id: give `HTTP.Client.origin` an address of your own.
- Finding an endpoint by `describeEndpoints`: the client sends each call to its region's address.
- Trying a call again, also with the items a batch leaves unprocessed.
- Going through the pages of a list by itself: a reply holds the key or token the next call takes.

## Notice

`Tests/Fixtures/smithy.json` is Amazon's own model of the service, copied unchanged from [aws/api-models-aws](https://github.com/aws/api-models-aws/blob/main/models/dynamodb/service/2012-08-10/dynamodb-2012-08-10.json). The [weekly update](.github/workflows/update.yml) copies it again. It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`, with Amazon's notice in `Tests/Fixtures/NOTICE`; so does `Tests/Fixtures/openapi.json`, which [amazon-smithy](https://github.com/rule-codes/amazon-smithy) makes from it. The licences of this package cover only what we add. This package is independent of Amazon, which neither makes nor endorses it.
