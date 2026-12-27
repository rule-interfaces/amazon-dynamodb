import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactGetItem: Hashable, Sendable, JSON.Coded {
        @Named("Get")
        public var get: Amazon.DynamoDB.Get

        public init(get: Amazon.DynamoDB.Get) {
            self.get = get
        }
    }
}
