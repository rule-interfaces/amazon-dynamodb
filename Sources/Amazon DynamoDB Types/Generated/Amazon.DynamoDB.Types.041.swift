import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeTableReplicaAutoScalingOutput: Hashable, Sendable, JSON.Coded {
        @Named("TableAutoScalingDescription")
        public var tableAutoScalingDescription: Amazon.DynamoDB.TableAutoScalingDescription?

        public init(tableAutoScalingDescription: Amazon.DynamoDB.TableAutoScalingDescription? = nil) {
            self.tableAutoScalingDescription = tableAutoScalingDescription
        }
    }
}
