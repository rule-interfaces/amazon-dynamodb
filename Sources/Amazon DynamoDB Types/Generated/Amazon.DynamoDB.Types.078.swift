import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactWriteItem: Hashable, Sendable, JSON.Coded {
        @Named("ConditionCheck")
        public var conditionCheck: Amazon.DynamoDB.ConditionCheck?
        @Named("Put")
        public var put: Amazon.DynamoDB.Put?
        @Named("Delete")
        public var delete: Amazon.DynamoDB.Delete?
        @Named("Update")
        public var update: Amazon.DynamoDB.Update?

        public init(conditionCheck: Amazon.DynamoDB.ConditionCheck? = nil, put: Amazon.DynamoDB.Put? = nil, delete: Amazon.DynamoDB.Delete? = nil, update: Amazon.DynamoDB.Update? = nil) {
            self.conditionCheck = conditionCheck
            self.put = put
            self.delete = delete
            self.update = update
        }
    }
}
