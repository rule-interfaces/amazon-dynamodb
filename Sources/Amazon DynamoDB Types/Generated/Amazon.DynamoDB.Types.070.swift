import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestoreTableToPointInTimeOutput: Hashable, Sendable, JSON.Coded {
        @Named("TableDescription")
        public var tableDescription: Amazon.DynamoDB.TableDescription?

        @inline(never)
        public init(tableDescription: Amazon.DynamoDB.TableDescription? = nil) {
            self.tableDescription = tableDescription
        }
    }
}
