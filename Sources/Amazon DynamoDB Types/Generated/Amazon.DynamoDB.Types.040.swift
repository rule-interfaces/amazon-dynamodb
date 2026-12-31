import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeTableOutput: Hashable, Sendable, JSON.Coded {
        @Named("Table")
        public var table: Amazon.DynamoDB.TableDescription?

        @inline(never)
        public init(table: Amazon.DynamoDB.TableDescription? = nil) {
            self.table = table
        }
    }
}
