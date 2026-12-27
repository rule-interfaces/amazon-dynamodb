#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_DynamoDB
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonDynamoDBContracts.API.BatchExecuteStatement.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.BatchExecuteStatement.route) }
            Self.record("AmazonDynamoDBContracts.API.BatchGetItem.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.BatchGetItem.route) }
            Self.record("AmazonDynamoDBContracts.API.BatchWriteItem.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.BatchWriteItem.route) }
            Self.record("AmazonDynamoDBContracts.API.CancelBulkOperation.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.CancelBulkOperation.route) }
            Self.record("AmazonDynamoDBContracts.API.CreateBackup.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.CreateBackup.route) }
            Self.record("AmazonDynamoDBContracts.API.CreateGlobalTable.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.CreateGlobalTable.route) }
            Self.record("AmazonDynamoDBContracts.API.CreateTable.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.CreateTable.route) }
            Self.record("AmazonDynamoDBContracts.API.DeleteBackup.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.DeleteBackup.route) }
            Self.record("AmazonDynamoDBContracts.API.DeleteItem.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.DeleteItem.route) }
            Self.record("AmazonDynamoDBContracts.API.DeleteResourcePolicy.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.DeleteResourcePolicy.route) }
            Self.record("AmazonDynamoDBContracts.API.DeleteTable.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.DeleteTable.route) }
            Self.record("AmazonDynamoDBContracts.API.DescribeBackup.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.DescribeBackup.route) }
            Self.record("AmazonDynamoDBContracts.API.DescribeBulkOperation.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.DescribeBulkOperation.route) }
            Self.record("AmazonDynamoDBContracts.API.DescribeContinuousBackups.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.DescribeContinuousBackups.route) }
            Self.record("AmazonDynamoDBContracts.API.DescribeContributorInsights.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.DescribeContributorInsights.route) }
            Self.record("AmazonDynamoDBContracts.API.DescribeEndpoints.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.DescribeEndpoints.route) }
            Self.record("AmazonDynamoDBContracts.API.DescribeExport.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.DescribeExport.route) }
            Self.record("AmazonDynamoDBContracts.API.DescribeGlobalTable.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.DescribeGlobalTable.route) }
            Self.record("AmazonDynamoDBContracts.API.DescribeGlobalTableSettings.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.DescribeGlobalTableSettings.route) }
            Self.record("AmazonDynamoDBContracts.API.DescribeImport.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.DescribeImport.route) }
            Self.record("AmazonDynamoDBContracts.API.DescribeKinesisStreamingDestination.route", expected: 1) {
                Benchmark.consume(AmazonDynamoDBContracts.API.DescribeKinesisStreamingDestination.route)
            }
            Self.record("AmazonDynamoDBContracts.API.DescribeLimits.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.DescribeLimits.route) }
            Self.record("AmazonDynamoDBContracts.API.DescribeTable.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.DescribeTable.route) }
            Self.record("AmazonDynamoDBContracts.API.DescribeTableReplicaAutoScaling.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.DescribeTableReplicaAutoScaling.route) }
            Self.record("AmazonDynamoDBContracts.API.DescribeTimeToLive.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.DescribeTimeToLive.route) }
            Self.record("AmazonDynamoDBContracts.API.DisableKinesisStreamingDestination.route", expected: 1) {
                Benchmark.consume(AmazonDynamoDBContracts.API.DisableKinesisStreamingDestination.route)
            }
            Self.record("AmazonDynamoDBContracts.API.EnableKinesisStreamingDestination.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.EnableKinesisStreamingDestination.route) }
            Self.record("AmazonDynamoDBContracts.API.ExecuteStatement.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.ExecuteStatement.route) }
            Self.record("AmazonDynamoDBContracts.API.ExecuteTransaction.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.ExecuteTransaction.route) }
            Self.record("AmazonDynamoDBContracts.API.ExportTableToPointInTime.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.ExportTableToPointInTime.route) }
            Self.record("AmazonDynamoDBContracts.API.GetItem.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.GetItem.route) }
            Self.record("AmazonDynamoDBContracts.API.GetResourcePolicy.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.GetResourcePolicy.route) }
            Self.record("AmazonDynamoDBContracts.API.ImportTable.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.ImportTable.route) }
            Self.record("AmazonDynamoDBContracts.API.ListBackups.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.ListBackups.route) }
            Self.record("AmazonDynamoDBContracts.API.ListBulkOperations.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.ListBulkOperations.route) }
            Self.record("AmazonDynamoDBContracts.API.ListContributorInsights.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.ListContributorInsights.route) }
            Self.record("AmazonDynamoDBContracts.API.ListExports.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.ListExports.route) }
            Self.record("AmazonDynamoDBContracts.API.ListGlobalTables.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.ListGlobalTables.route) }
            Self.record("AmazonDynamoDBContracts.API.ListImports.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.ListImports.route) }
            Self.record("AmazonDynamoDBContracts.API.ListTables.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.ListTables.route) }
            Self.record("AmazonDynamoDBContracts.API.ListTagsOfResource.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.ListTagsOfResource.route) }
            Self.record("AmazonDynamoDBContracts.API.PutItem.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.PutItem.route) }
            Self.record("AmazonDynamoDBContracts.API.PutResourcePolicy.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.PutResourcePolicy.route) }
            Self.record("AmazonDynamoDBContracts.API.Query.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.Query.route) }
            Self.record("AmazonDynamoDBContracts.API.RestoreTableFromBackup.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.RestoreTableFromBackup.route) }
            Self.record("AmazonDynamoDBContracts.API.RestoreTableToPointInTime.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.RestoreTableToPointInTime.route) }
            Self.record("AmazonDynamoDBContracts.API.Scan.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.Scan.route) }
            Self.record("AmazonDynamoDBContracts.API.SearchVectors.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.SearchVectors.route) }
            Self.record("AmazonDynamoDBContracts.API.StartBulkPutItems.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.StartBulkPutItems.route) }
            Self.record("AmazonDynamoDBContracts.API.TagResource.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.TagResource.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("AmazonDynamoDBContracts.API.TransactGetItems.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.TransactGetItems.route) }
            Self.record("AmazonDynamoDBContracts.API.TransactWriteItems.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.TransactWriteItems.route) }
            Self.record("AmazonDynamoDBContracts.API.UntagResource.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.UntagResource.route) }
            Self.record("AmazonDynamoDBContracts.API.UpdateContinuousBackups.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.UpdateContinuousBackups.route) }
            Self.record("AmazonDynamoDBContracts.API.UpdateContributorInsights.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.UpdateContributorInsights.route) }
            Self.record("AmazonDynamoDBContracts.API.UpdateGlobalTable.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.UpdateGlobalTable.route) }
            Self.record("AmazonDynamoDBContracts.API.UpdateGlobalTableSettings.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.UpdateGlobalTableSettings.route) }
            Self.record("AmazonDynamoDBContracts.API.UpdateItem.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.UpdateItem.route) }
            Self.record("AmazonDynamoDBContracts.API.UpdateKinesisStreamingDestination.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.UpdateKinesisStreamingDestination.route) }
            Self.record("AmazonDynamoDBContracts.API.UpdateTable.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.UpdateTable.route) }
            Self.record("AmazonDynamoDBContracts.API.UpdateTableReplicaAutoScaling.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.UpdateTableReplicaAutoScaling.route) }
            Self.record("AmazonDynamoDBContracts.API.UpdateTimeToLive.route", expected: 1) { Benchmark.consume(AmazonDynamoDBContracts.API.UpdateTimeToLive.route) }
        }
    }
#endif
