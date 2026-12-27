import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeToLiveSpecification: Hashable, Sendable, JSON.Coded {
        @Named("Enabled")
        public var enabled: Bool
        @Named("AttributeName")
        public var attributeName: String

        public init(enabled: Bool, attributeName: String) {
            self.enabled = enabled
            self.attributeName = attributeName
        }
    }
}
