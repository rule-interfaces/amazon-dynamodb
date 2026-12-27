public import Amazon_DynamoDB_Types

extension Amazon.DynamoDB {
    public struct Path: Sendable {
        package let contract: AmazonDynamoDBContracts.API

        public init(_ api: AmazonDynamoDBContracts.API) { contract = api }
    }
}

extension Amazon.DynamoDB.Path {
    public func batchExecuteStatement(
        statements: [Amazon.DynamoDB.BatchStatementRequest],
        returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.BatchExecuteStatement.ReturnConsumedCapacity? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.BatchExecuteStatementOutput {
        try await self.contract.batchExecuteStatement(AmazonDynamoDBContracts.API.Request.BatchExecuteStatement(statements: statements, returnConsumedCapacity: returnConsumedCapacity))
    }

    public func batchGetItem(
        requestItems: [String: Amazon.DynamoDB.KeysAndAttributes],
        returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.BatchGetItem.ReturnConsumedCapacity? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.BatchGetItemOutput {
        try await self.contract.batchGetItem(AmazonDynamoDBContracts.API.Request.BatchGetItem(requestItems: requestItems, returnConsumedCapacity: returnConsumedCapacity))
    }

    public func batchWriteItem(
        requestItems: [String: [Amazon.DynamoDB.WriteRequest]],
        returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.BatchWriteItem.ReturnConsumedCapacity? = nil,
        returnItemCollectionMetrics: AmazonDynamoDBContracts.API.Request.BatchWriteItem.ReturnItemCollectionMetrics? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.BatchWriteItemOutput {
        try await self.contract.batchWriteItem(
            AmazonDynamoDBContracts.API.Request.BatchWriteItem(requestItems: requestItems, returnConsumedCapacity: returnConsumedCapacity, returnItemCollectionMetrics: returnItemCollectionMetrics)
        )
    }

    public func cancelBulkOperation(bulkOperationArn: String) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.CancelBulkOperationOutput {
        try await self.contract.cancelBulkOperation(AmazonDynamoDBContracts.API.Request.CancelBulkOperation(bulkOperationArn: bulkOperationArn))
    }

    public func createBackup(tableName: String, backupName: String) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.CreateBackupOutput {
        try await self.contract.createBackup(AmazonDynamoDBContracts.API.Request.CreateBackup(tableName: tableName, backupName: backupName))
    }

    public func createGlobalTable(globalTableName: String, replicationGroup: [Amazon.DynamoDB.Replica]) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.CreateGlobalTableOutput {
        try await self.contract.createGlobalTable(AmazonDynamoDBContracts.API.Request.CreateGlobalTable(globalTableName: globalTableName, replicationGroup: replicationGroup))
    }

    public func createTable(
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
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.CreateTableOutput {
        try await self.contract.createTable(
            AmazonDynamoDBContracts.API.Request.CreateTable(
                tableName: tableName,
                attributeDefinitions: attributeDefinitions,
                keySchema: keySchema,
                localSecondaryIndexes: localSecondaryIndexes,
                globalSecondaryIndexes: globalSecondaryIndexes,
                billingMode: billingMode,
                provisionedThroughput: provisionedThroughput,
                streamSpecification: streamSpecification,
                sseSpecification: sseSpecification,
                tags: tags,
                tableClass: tableClass,
                deletionProtectionEnabled: deletionProtectionEnabled,
                warmThroughput: warmThroughput,
                resourcePolicy: resourcePolicy,
                onDemandThroughput: onDemandThroughput,
                globalTableSourceArn: globalTableSourceArn,
                globalTableSettingsReplicationMode: globalTableSettingsReplicationMode,
                vectorIndexes: vectorIndexes
            )
        )
    }

    public func deleteBackup(backupArn: String) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DeleteBackupOutput {
        try await self.contract.deleteBackup(AmazonDynamoDBContracts.API.Request.DeleteBackup(backupArn: backupArn))
    }

    public func deleteItem(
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
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DeleteItemOutput {
        try await self.contract.deleteItem(
            AmazonDynamoDBContracts.API.Request.DeleteItem(
                tableName: tableName,
                key: key,
                expected: expected,
                conditionalOperator: conditionalOperator,
                returnValues: returnValues,
                returnConsumedCapacity: returnConsumedCapacity,
                returnItemCollectionMetrics: returnItemCollectionMetrics,
                conditionExpression: conditionExpression,
                expressionAttributeNames: expressionAttributeNames,
                expressionAttributeValues: expressionAttributeValues,
                returnValuesOnConditionCheckFailure: returnValuesOnConditionCheckFailure
            )
        )
    }

    public func deleteResourcePolicy(resourceArn: String, expectedRevisionId: String? = nil) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DeleteResourcePolicyOutput {
        try await self.contract.deleteResourcePolicy(AmazonDynamoDBContracts.API.Request.DeleteResourcePolicy(resourceArn: resourceArn, expectedRevisionId: expectedRevisionId))
    }

    public func deleteTable(tableName: String) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DeleteTableOutput {
        try await self.contract.deleteTable(AmazonDynamoDBContracts.API.Request.DeleteTable(tableName: tableName))
    }

    public func describeBackup(backupArn: String) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeBackupOutput {
        try await self.contract.describeBackup(AmazonDynamoDBContracts.API.Request.DescribeBackup(backupArn: backupArn))
    }

    public func describeBulkOperation(bulkOperationArn: String) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeBulkOperationOutput {
        try await self.contract.describeBulkOperation(AmazonDynamoDBContracts.API.Request.DescribeBulkOperation(bulkOperationArn: bulkOperationArn))
    }

    public func describeContinuousBackups(tableName: String) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeContinuousBackupsOutput {
        try await self.contract.describeContinuousBackups(AmazonDynamoDBContracts.API.Request.DescribeContinuousBackups(tableName: tableName))
    }

    public func describeContributorInsights(tableName: String, indexName: String? = nil) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeContributorInsightsOutput {
        try await self.contract.describeContributorInsights(AmazonDynamoDBContracts.API.Request.DescribeContributorInsights(tableName: tableName, indexName: indexName))
    }

    public func describeEndpoints() async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeEndpointsResponse {
        try await self.contract.describeEndpoints(AmazonDynamoDBContracts.API.Request.DescribeEndpoints())
    }

    public func describeExport(exportArn: String) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeExportOutput {
        try await self.contract.describeExport(AmazonDynamoDBContracts.API.Request.DescribeExport(exportArn: exportArn))
    }

    public func describeGlobalTable(globalTableName: String) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeGlobalTableOutput {
        try await self.contract.describeGlobalTable(AmazonDynamoDBContracts.API.Request.DescribeGlobalTable(globalTableName: globalTableName))
    }

    public func describeGlobalTableSettings(globalTableName: String) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeGlobalTableSettingsOutput {
        try await self.contract.describeGlobalTableSettings(AmazonDynamoDBContracts.API.Request.DescribeGlobalTableSettings(globalTableName: globalTableName))
    }

    public func describeImport(importArn: String) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeImportOutput {
        try await self.contract.describeImport(AmazonDynamoDBContracts.API.Request.DescribeImport(importArn: importArn))
    }

    public func describeKinesisStreamingDestination(tableName: String) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeKinesisStreamingDestinationOutput {
        try await self.contract.describeKinesisStreamingDestination(AmazonDynamoDBContracts.API.Request.DescribeKinesisStreamingDestination(tableName: tableName))
    }

    public func describeLimits() async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeLimitsOutput {
        try await self.contract.describeLimits(AmazonDynamoDBContracts.API.Request.DescribeLimits())
    }

    public func describeTable(tableName: String) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeTableOutput {
        try await self.contract.describeTable(AmazonDynamoDBContracts.API.Request.DescribeTable(tableName: tableName))
    }

    public func describeTableReplicaAutoScaling(tableName: String) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeTableReplicaAutoScalingOutput {
        try await self.contract.describeTableReplicaAutoScaling(AmazonDynamoDBContracts.API.Request.DescribeTableReplicaAutoScaling(tableName: tableName))
    }

    public func describeTimeToLive(tableName: String) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.DescribeTimeToLiveOutput {
        try await self.contract.describeTimeToLive(AmazonDynamoDBContracts.API.Request.DescribeTimeToLive(tableName: tableName))
    }

    public func disableKinesisStreamingDestination(
        tableName: String,
        streamArn: String,
        enableKinesisStreamingConfiguration: Amazon.DynamoDB.EnableKinesisStreamingConfiguration? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.KinesisStreamingDestinationOutput {
        try await self.contract.disableKinesisStreamingDestination(
            AmazonDynamoDBContracts.API.Request.DisableKinesisStreamingDestination(tableName: tableName, streamArn: streamArn, enableKinesisStreamingConfiguration: enableKinesisStreamingConfiguration)
        )
    }

    public func enableKinesisStreamingDestination(
        tableName: String,
        streamArn: String,
        enableKinesisStreamingConfiguration: Amazon.DynamoDB.EnableKinesisStreamingConfiguration? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.KinesisStreamingDestinationOutput {
        try await self.contract.enableKinesisStreamingDestination(
            AmazonDynamoDBContracts.API.Request.EnableKinesisStreamingDestination(tableName: tableName, streamArn: streamArn, enableKinesisStreamingConfiguration: enableKinesisStreamingConfiguration)
        )
    }

    public func executeStatement(
        statement: String,
        parameters: [Amazon.DynamoDB.AttributeValue]? = nil,
        consistentRead: Bool? = nil,
        nextToken: String? = nil,
        returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.ExecuteStatement.ReturnConsumedCapacity? = nil,
        limit: Int32? = nil,
        returnValuesOnConditionCheckFailure: AmazonDynamoDBContracts.API.Request.ExecuteStatement.ReturnValuesOnConditionCheckFailure? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ExecuteStatementOutput {
        try await self.contract.executeStatement(
            AmazonDynamoDBContracts.API.Request.ExecuteStatement(
                statement: statement,
                parameters: parameters,
                consistentRead: consistentRead,
                nextToken: nextToken,
                returnConsumedCapacity: returnConsumedCapacity,
                limit: limit,
                returnValuesOnConditionCheckFailure: returnValuesOnConditionCheckFailure
            )
        )
    }

    public func executeTransaction(
        transactStatements: [Amazon.DynamoDB.ParameterizedStatement],
        clientRequestToken: String? = nil,
        returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.ExecuteTransaction.ReturnConsumedCapacity? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ExecuteTransactionOutput {
        try await self.contract.executeTransaction(
            AmazonDynamoDBContracts.API.Request.ExecuteTransaction(transactStatements: transactStatements, clientRequestToken: clientRequestToken, returnConsumedCapacity: returnConsumedCapacity)
        )
    }

    public func exportTableToPointInTime(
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
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ExportTableToPointInTimeOutput {
        try await self.contract.exportTableToPointInTime(
            AmazonDynamoDBContracts.API.Request.ExportTableToPointInTime(
                tableArn: tableArn,
                s3Bucket: s3Bucket,
                exportTime: exportTime,
                clientToken: clientToken,
                s3BucketOwner: s3BucketOwner,
                s3Prefix: s3Prefix,
                s3SseAlgorithm: s3SseAlgorithm,
                s3SseKmsKeyId: s3SseKmsKeyId,
                exportFormat: exportFormat,
                exportType: exportType,
                incrementalExportSpecification: incrementalExportSpecification,
                filterSpecification: filterSpecification
            )
        )
    }

    public func getItem(
        tableName: String,
        key: [String: Amazon.DynamoDB.AttributeValue],
        attributesToGet: [String]? = nil,
        consistentRead: Bool? = nil,
        returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.GetItem.ReturnConsumedCapacity? = nil,
        projectionExpression: String? = nil,
        expressionAttributeNames: [String: String]? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.GetItemOutput {
        try await self.contract.getItem(
            AmazonDynamoDBContracts.API.Request.GetItem(
                tableName: tableName,
                key: key,
                attributesToGet: attributesToGet,
                consistentRead: consistentRead,
                returnConsumedCapacity: returnConsumedCapacity,
                projectionExpression: projectionExpression,
                expressionAttributeNames: expressionAttributeNames
            )
        )
    }

    public func getResourcePolicy(resourceArn: String) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.GetResourcePolicyOutput {
        try await self.contract.getResourcePolicy(AmazonDynamoDBContracts.API.Request.GetResourcePolicy(resourceArn: resourceArn))
    }

    public func importTable(
        s3BucketSource: Amazon.DynamoDB.S3BucketSource,
        inputFormat: AmazonDynamoDBContracts.API.Request.ImportTable.InputFormat,
        tableCreationParameters: Amazon.DynamoDB.TableCreationParameters,
        clientToken: String? = nil,
        inputFormatOptions: Amazon.DynamoDB.InputFormatOptions? = nil,
        inputCompressionType: AmazonDynamoDBContracts.API.Request.ImportTable.InputCompressionType? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ImportTableOutput {
        try await self.contract.importTable(
            AmazonDynamoDBContracts.API.Request.ImportTable(
                s3BucketSource: s3BucketSource,
                inputFormat: inputFormat,
                tableCreationParameters: tableCreationParameters,
                clientToken: clientToken,
                inputFormatOptions: inputFormatOptions,
                inputCompressionType: inputCompressionType
            )
        )
    }

    public func listBackups(
        tableName: String? = nil,
        limit: Int32? = nil,
        timeRangeLowerBound: Double? = nil,
        timeRangeUpperBound: Double? = nil,
        exclusiveStartBackupArn: String? = nil,
        backupType: AmazonDynamoDBContracts.API.Request.ListBackups.BackupType? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ListBackupsOutput {
        try await self.contract.listBackups(
            AmazonDynamoDBContracts.API.Request.ListBackups(
                tableName: tableName,
                limit: limit,
                timeRangeLowerBound: timeRangeLowerBound,
                timeRangeUpperBound: timeRangeUpperBound,
                exclusiveStartBackupArn: exclusiveStartBackupArn,
                backupType: backupType
            )
        )
    }

    public func listBulkOperations(maxResults: Int32? = nil, nextToken: String? = nil) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ListBulkOperationsOutput {
        try await self.contract.listBulkOperations(AmazonDynamoDBContracts.API.Request.ListBulkOperations(maxResults: maxResults, nextToken: nextToken))
    }

    public func listContributorInsights(
        tableName: String? = nil,
        nextToken: String? = nil,
        maxResults: Int32? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ListContributorInsightsOutput {
        try await self.contract.listContributorInsights(AmazonDynamoDBContracts.API.Request.ListContributorInsights(tableName: tableName, nextToken: nextToken, maxResults: maxResults))
    }

    public func listExports(tableArn: String? = nil, maxResults: Int32? = nil, nextToken: String? = nil) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ListExportsOutput {
        try await self.contract.listExports(AmazonDynamoDBContracts.API.Request.ListExports(tableArn: tableArn, maxResults: maxResults, nextToken: nextToken))
    }

    public func listGlobalTables(
        exclusiveStartGlobalTableName: String? = nil,
        limit: Int32? = nil,
        regionName: String? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ListGlobalTablesOutput {
        try await self.contract.listGlobalTables(
            AmazonDynamoDBContracts.API.Request.ListGlobalTables(exclusiveStartGlobalTableName: exclusiveStartGlobalTableName, limit: limit, regionName: regionName)
        )
    }

    public func listImports(tableArn: String? = nil, pageSize: Int32? = nil, nextToken: String? = nil) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ListImportsOutput {
        try await self.contract.listImports(AmazonDynamoDBContracts.API.Request.ListImports(tableArn: tableArn, pageSize: pageSize, nextToken: nextToken))
    }

    public func listTables(exclusiveStartTableName: String? = nil, limit: Int32? = nil) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ListTablesOutput {
        try await self.contract.listTables(AmazonDynamoDBContracts.API.Request.ListTables(exclusiveStartTableName: exclusiveStartTableName, limit: limit))
    }

    public func listTagsOfResource(resourceArn: String, nextToken: String? = nil) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ListTagsOfResourceOutput {
        try await self.contract.listTagsOfResource(AmazonDynamoDBContracts.API.Request.ListTagsOfResource(resourceArn: resourceArn, nextToken: nextToken))
    }

    public func putItem(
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
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.PutItemOutput {
        try await self.contract.putItem(
            AmazonDynamoDBContracts.API.Request.PutItem(
                tableName: tableName,
                item: item,
                expected: expected,
                returnValues: returnValues,
                returnConsumedCapacity: returnConsumedCapacity,
                returnItemCollectionMetrics: returnItemCollectionMetrics,
                conditionalOperator: conditionalOperator,
                conditionExpression: conditionExpression,
                expressionAttributeNames: expressionAttributeNames,
                expressionAttributeValues: expressionAttributeValues,
                returnValuesOnConditionCheckFailure: returnValuesOnConditionCheckFailure
            )
        )
    }

    public func putResourcePolicy(
        resourceArn: String,
        policy: String,
        expectedRevisionId: String? = nil,
        confirmRemoveSelfResourceAccess: Bool? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.PutResourcePolicyOutput {
        try await self.contract.putResourcePolicy(
            AmazonDynamoDBContracts.API.Request.PutResourcePolicy(
                resourceArn: resourceArn,
                policy: policy,
                expectedRevisionId: expectedRevisionId,
                confirmRemoveSelfResourceAccess: confirmRemoveSelfResourceAccess
            )
        )
    }

    public func query(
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
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.QueryOutput {
        try await self.contract.query(
            AmazonDynamoDBContracts.API.Request.Query(
                tableName: tableName,
                indexName: indexName,
                select: select,
                attributesToGet: attributesToGet,
                limit: limit,
                consistentRead: consistentRead,
                keyConditions: keyConditions,
                queryFilter: queryFilter,
                conditionalOperator: conditionalOperator,
                scanIndexForward: scanIndexForward,
                exclusiveStartKey: exclusiveStartKey,
                returnConsumedCapacity: returnConsumedCapacity,
                projectionExpression: projectionExpression,
                filterExpression: filterExpression,
                keyConditionExpression: keyConditionExpression,
                expressionAttributeNames: expressionAttributeNames,
                expressionAttributeValues: expressionAttributeValues
            )
        )
    }

    public func restoreTableFromBackup(
        targetTableName: String,
        backupArn: String,
        billingModeOverride: AmazonDynamoDBContracts.API.Request.RestoreTableFromBackup.BillingModeOverride? = nil,
        globalSecondaryIndexOverride: [Amazon.DynamoDB.GlobalSecondaryIndex]? = nil,
        localSecondaryIndexOverride: [Amazon.DynamoDB.LocalSecondaryIndex]? = nil,
        provisionedThroughputOverride: Amazon.DynamoDB.ProvisionedThroughput? = nil,
        onDemandThroughputOverride: Amazon.DynamoDB.OnDemandThroughput? = nil,
        sseSpecificationOverride: Amazon.DynamoDB.SSESpecification? = nil,
        vectorIndexOverride: [Amazon.DynamoDB.VectorIndex]? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.RestoreTableFromBackupOutput {
        try await self.contract.restoreTableFromBackup(
            AmazonDynamoDBContracts.API.Request.RestoreTableFromBackup(
                targetTableName: targetTableName,
                backupArn: backupArn,
                billingModeOverride: billingModeOverride,
                globalSecondaryIndexOverride: globalSecondaryIndexOverride,
                localSecondaryIndexOverride: localSecondaryIndexOverride,
                provisionedThroughputOverride: provisionedThroughputOverride,
                onDemandThroughputOverride: onDemandThroughputOverride,
                sseSpecificationOverride: sseSpecificationOverride,
                vectorIndexOverride: vectorIndexOverride
            )
        )
    }

    public func restoreTableToPointInTime(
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
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.RestoreTableToPointInTimeOutput {
        try await self.contract.restoreTableToPointInTime(
            AmazonDynamoDBContracts.API.Request.RestoreTableToPointInTime(
                targetTableName: targetTableName,
                sourceTableArn: sourceTableArn,
                sourceTableName: sourceTableName,
                useLatestRestorableTime: useLatestRestorableTime,
                restoreDateTime: restoreDateTime,
                billingModeOverride: billingModeOverride,
                globalSecondaryIndexOverride: globalSecondaryIndexOverride,
                localSecondaryIndexOverride: localSecondaryIndexOverride,
                provisionedThroughputOverride: provisionedThroughputOverride,
                onDemandThroughputOverride: onDemandThroughputOverride,
                sseSpecificationOverride: sseSpecificationOverride,
                vectorIndexOverride: vectorIndexOverride
            )
        )
    }

    public func scan(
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
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.ScanOutput {
        try await self.contract.scan(
            AmazonDynamoDBContracts.API.Request.Scan(
                tableName: tableName,
                indexName: indexName,
                attributesToGet: attributesToGet,
                limit: limit,
                select: select,
                scanFilter: scanFilter,
                conditionalOperator: conditionalOperator,
                exclusiveStartKey: exclusiveStartKey,
                returnConsumedCapacity: returnConsumedCapacity,
                totalSegments: totalSegments,
                segment: segment,
                projectionExpression: projectionExpression,
                filterExpression: filterExpression,
                expressionAttributeNames: expressionAttributeNames,
                expressionAttributeValues: expressionAttributeValues,
                consistentRead: consistentRead
            )
        )
    }

    public func searchVectors(
        tableName: String,
        indexName: String,
        searchVector: [Amazon.DynamoDB.AttributeValue],
        topK: Int32,
        returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.SearchVectors.ReturnConsumedCapacity? = nil,
        expressionAttributeNames: [String: String]? = nil,
        expressionAttributeValues: [String: Amazon.DynamoDB.AttributeValue]? = nil,
        projectionExpression: String? = nil,
        searchConditionExpression: String? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.SearchVectorsOutput {
        try await self.contract.searchVectors(
            AmazonDynamoDBContracts.API.Request.SearchVectors(
                tableName: tableName,
                indexName: indexName,
                searchVector: searchVector,
                topK: topK,
                returnConsumedCapacity: returnConsumedCapacity,
                expressionAttributeNames: expressionAttributeNames,
                expressionAttributeValues: expressionAttributeValues,
                projectionExpression: projectionExpression,
                searchConditionExpression: searchConditionExpression
            )
        )
    }

    public func startBulkPutItems(
        inputS3Configuration: Amazon.DynamoDB.InputS3Configuration,
        outputS3Configuration: Amazon.DynamoDB.OutputS3Configuration,
        tableName: String,
        clientToken: String? = nil,
        maxWriteRequestUnits: Int64? = nil,
        performanceTier: AmazonDynamoDBContracts.API.Request.StartBulkPutItems.PerformanceTier? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.StartBulkPutItemsOutput {
        try await self.contract.startBulkPutItems(
            AmazonDynamoDBContracts.API.Request.StartBulkPutItems(
                inputS3Configuration: inputS3Configuration,
                outputS3Configuration: outputS3Configuration,
                tableName: tableName,
                clientToken: clientToken,
                maxWriteRequestUnits: maxWriteRequestUnits,
                performanceTier: performanceTier
            )
        )
    }

    public func tagResource(resourceArn: String, tags: [Amazon.DynamoDB.Tag]) async throws(Amazon.DynamoDB.Failure) {
        try await self.contract.tagResource(AmazonDynamoDBContracts.API.Request.TagResource(resourceArn: resourceArn, tags: tags))
    }

    public func transactGetItems(
        transactItems: [Amazon.DynamoDB.TransactGetItem],
        returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.TransactGetItems.ReturnConsumedCapacity? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.TransactGetItemsOutput {
        try await self.contract.transactGetItems(AmazonDynamoDBContracts.API.Request.TransactGetItems(transactItems: transactItems, returnConsumedCapacity: returnConsumedCapacity))
    }

    public func transactWriteItems(
        transactItems: [Amazon.DynamoDB.TransactWriteItem],
        returnConsumedCapacity: AmazonDynamoDBContracts.API.Request.TransactWriteItems.ReturnConsumedCapacity? = nil,
        returnItemCollectionMetrics: AmazonDynamoDBContracts.API.Request.TransactWriteItems.ReturnItemCollectionMetrics? = nil,
        clientRequestToken: String? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.TransactWriteItemsOutput {
        try await self.contract.transactWriteItems(
            AmazonDynamoDBContracts.API.Request.TransactWriteItems(
                transactItems: transactItems,
                returnConsumedCapacity: returnConsumedCapacity,
                returnItemCollectionMetrics: returnItemCollectionMetrics,
                clientRequestToken: clientRequestToken
            )
        )
    }

    public func untagResource(resourceArn: String, tagKeys: [String]) async throws(Amazon.DynamoDB.Failure) {
        try await self.contract.untagResource(AmazonDynamoDBContracts.API.Request.UntagResource(resourceArn: resourceArn, tagKeys: tagKeys))
    }

    public func updateContinuousBackups(
        tableName: String,
        pointInTimeRecoverySpecification: Amazon.DynamoDB.PointInTimeRecoverySpecification
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.UpdateContinuousBackupsOutput {
        try await self.contract.updateContinuousBackups(
            AmazonDynamoDBContracts.API.Request.UpdateContinuousBackups(tableName: tableName, pointInTimeRecoverySpecification: pointInTimeRecoverySpecification)
        )
    }

    public func updateContributorInsights(
        tableName: String,
        contributorInsightsAction: AmazonDynamoDBContracts.API.Request.UpdateContributorInsights.ContributorInsightsAction,
        indexName: String? = nil,
        contributorInsightsMode: AmazonDynamoDBContracts.API.Request.UpdateContributorInsights.ContributorInsightsMode? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.UpdateContributorInsightsOutput {
        try await self.contract.updateContributorInsights(
            AmazonDynamoDBContracts.API.Request.UpdateContributorInsights(
                tableName: tableName,
                contributorInsightsAction: contributorInsightsAction,
                indexName: indexName,
                contributorInsightsMode: contributorInsightsMode
            )
        )
    }

    public func updateGlobalTable(globalTableName: String, replicaUpdates: [Amazon.DynamoDB.ReplicaUpdate]) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.UpdateGlobalTableOutput {
        try await self.contract.updateGlobalTable(AmazonDynamoDBContracts.API.Request.UpdateGlobalTable(globalTableName: globalTableName, replicaUpdates: replicaUpdates))
    }

    public func updateGlobalTableSettings(
        globalTableName: String,
        globalTableBillingMode: AmazonDynamoDBContracts.API.Request.UpdateGlobalTableSettings.GlobalTableBillingMode? = nil,
        globalTableProvisionedWriteCapacityUnits: Int64? = nil,
        globalTableProvisionedWriteCapacityAutoScalingSettingsUpdate: Amazon.DynamoDB.AutoScalingSettingsUpdate? = nil,
        globalTableGlobalSecondaryIndexSettingsUpdate: [Amazon.DynamoDB.GlobalTableGlobalSecondaryIndexSettingsUpdate]? = nil,
        replicaSettingsUpdate: [Amazon.DynamoDB.ReplicaSettingsUpdate]? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.UpdateGlobalTableSettingsOutput {
        try await self.contract.updateGlobalTableSettings(
            AmazonDynamoDBContracts.API.Request.UpdateGlobalTableSettings(
                globalTableName: globalTableName,
                globalTableBillingMode: globalTableBillingMode,
                globalTableProvisionedWriteCapacityUnits: globalTableProvisionedWriteCapacityUnits,
                globalTableProvisionedWriteCapacityAutoScalingSettingsUpdate: globalTableProvisionedWriteCapacityAutoScalingSettingsUpdate,
                globalTableGlobalSecondaryIndexSettingsUpdate: globalTableGlobalSecondaryIndexSettingsUpdate,
                replicaSettingsUpdate: replicaSettingsUpdate
            )
        )
    }

    public func updateItem(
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
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.UpdateItemOutput {
        try await self.contract.updateItem(
            AmazonDynamoDBContracts.API.Request.UpdateItem(
                tableName: tableName,
                key: key,
                attributeUpdates: attributeUpdates,
                expected: expected,
                conditionalOperator: conditionalOperator,
                returnValues: returnValues,
                returnConsumedCapacity: returnConsumedCapacity,
                returnItemCollectionMetrics: returnItemCollectionMetrics,
                updateExpression: updateExpression,
                conditionExpression: conditionExpression,
                expressionAttributeNames: expressionAttributeNames,
                expressionAttributeValues: expressionAttributeValues,
                returnValuesOnConditionCheckFailure: returnValuesOnConditionCheckFailure
            )
        )
    }

    public func updateKinesisStreamingDestination(
        tableName: String,
        streamArn: String,
        updateKinesisStreamingConfiguration: Amazon.DynamoDB.UpdateKinesisStreamingConfiguration? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.UpdateKinesisStreamingDestinationOutput {
        try await self.contract.updateKinesisStreamingDestination(
            AmazonDynamoDBContracts.API.Request.UpdateKinesisStreamingDestination(tableName: tableName, streamArn: streamArn, updateKinesisStreamingConfiguration: updateKinesisStreamingConfiguration)
        )
    }

    public func updateTable(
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
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.UpdateTableOutput {
        try await self.contract.updateTable(
            AmazonDynamoDBContracts.API.Request.UpdateTable(
                tableName: tableName,
                attributeDefinitions: attributeDefinitions,
                billingMode: billingMode,
                provisionedThroughput: provisionedThroughput,
                globalSecondaryIndexUpdates: globalSecondaryIndexUpdates,
                streamSpecification: streamSpecification,
                sseSpecification: sseSpecification,
                replicaUpdates: replicaUpdates,
                tableClass: tableClass,
                deletionProtectionEnabled: deletionProtectionEnabled,
                multiRegionConsistency: multiRegionConsistency,
                globalTableWitnessUpdates: globalTableWitnessUpdates,
                onDemandThroughput: onDemandThroughput,
                warmThroughput: warmThroughput,
                globalTableSettingsReplicationMode: globalTableSettingsReplicationMode,
                disassociationProtectionEnabled: disassociationProtectionEnabled,
                vectorIndexUpdates: vectorIndexUpdates
            )
        )
    }

    public func updateTableReplicaAutoScaling(
        tableName: String,
        globalSecondaryIndexUpdates: [Amazon.DynamoDB.GlobalSecondaryIndexAutoScalingUpdate]? = nil,
        provisionedWriteCapacityAutoScalingUpdate: Amazon.DynamoDB.AutoScalingSettingsUpdate? = nil,
        replicaUpdates: [Amazon.DynamoDB.ReplicaAutoScalingUpdate]? = nil
    ) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.UpdateTableReplicaAutoScalingOutput {
        try await self.contract.updateTableReplicaAutoScaling(
            AmazonDynamoDBContracts.API.Request.UpdateTableReplicaAutoScaling(
                tableName: tableName,
                globalSecondaryIndexUpdates: globalSecondaryIndexUpdates,
                provisionedWriteCapacityAutoScalingUpdate: provisionedWriteCapacityAutoScalingUpdate,
                replicaUpdates: replicaUpdates
            )
        )
    }

    public func updateTimeToLive(tableName: String, timeToLiveSpecification: Amazon.DynamoDB.TimeToLiveSpecification) async throws(Amazon.DynamoDB.Failure) -> Amazon.DynamoDB.UpdateTimeToLiveOutput {
        try await self.contract.updateTimeToLive(AmazonDynamoDBContracts.API.Request.UpdateTimeToLive(tableName: tableName, timeToLiveSpecification: timeToLiveSpecification))
    }
}
