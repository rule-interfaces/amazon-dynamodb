# amazon-dynamodb

An unofficial interface for the Amazon API. Not affiliated with Amazon.

Amazon DynamoDB's API as typed Swift, generated from Amazon's own model

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-dynamodb", branch: "main")`
- `.product(name: "Amazon DynamoDB", package: "amazon-dynamodb")`
- `.product(name: "Amazon DynamoDB HTTP Client", package: "amazon-dynamodb")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon DynamoDB Test Support", package: "amazon-dynamodb")`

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

`Tests/Fixtures/smithy.json` is Amazon's own model of the service, 62 operations, copied unchanged from [aws/api-models-aws](https://github.com/aws/api-models-aws/blob/2db75858fb106a3570a7f936172e785c7b2f12c1/models/dynamodb/service/2012-08-10/dynamodb-2012-08-10.json). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`, with Amazon's notice in `Tests/Fixtures/NOTICE`; so does `Tests/Fixtures/openapi.json`, which [amazon-smithy](https://github.com/rule-codes/amazon-smithy) makes from it. The licences of this package cover only what we add. This package is independent of Amazon, which neither makes nor endorses it.

`swift run --traits Generator "Amazon DynamoDB Generator" generate` writes the description and the code again, and `coverage` in the place of `generate` lists what is missing.

`Amazon.DynamoDB.client(credential:region:now:over:)` signs each call. The region `local` is DynamoDB on this machine, at `http://localhost:8000`.

A refusal holds Amazon's code and message, the request's id, and what Amazon adds to it: the item a failed condition found, the reason of each item of a cancelled transaction, and what was throttled.
