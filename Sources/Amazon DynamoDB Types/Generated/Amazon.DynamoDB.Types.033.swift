import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeEndpointsResponse: Hashable, Sendable, JSON.Coded {
        @Named("Endpoints")
        public var endpoints: [Amazon.DynamoDB.Endpoint]

        public init(endpoints: [Amazon.DynamoDB.Endpoint]) {
            self.endpoints = endpoints
        }
    }
}
