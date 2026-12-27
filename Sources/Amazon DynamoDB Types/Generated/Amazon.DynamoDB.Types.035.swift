import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeGlobalTableOutput: Hashable, Sendable, JSON.Coded {
        @Named("GlobalTableDescription")
        public var globalTableDescription: Amazon.DynamoDB.GlobalTableDescription?

        public init(globalTableDescription: Amazon.DynamoDB.GlobalTableDescription? = nil) {
            self.globalTableDescription = globalTableDescription
        }
    }
}
