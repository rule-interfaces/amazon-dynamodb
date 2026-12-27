import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThrottlingReason: Hashable, Sendable, JSON.Coded {
        @Named("reason")
        public var reason: String?
        @Named("resource")
        public var resource: String?

        public init(reason: String? = nil, resource: String? = nil) {
            self.reason = reason
            self.resource = resource
        }
    }
}
