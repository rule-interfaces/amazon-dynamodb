import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeImportOutput: Hashable, Sendable, JSON.Coded {
        @Named("ImportTableDescription")
        public var importTableDescription: Amazon.DynamoDB.ImportTableDescription

        public init(importTableDescription: Amazon.DynamoDB.ImportTableDescription) {
            self.importTableDescription = importTableDescription
        }
    }
}
