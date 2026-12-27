import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorAttributeDefinition: Hashable, Sendable, JSON.Coded {
        @Named("AttributeName")
        public var attributeName: String

        public init(attributeName: String) {
            self.attributeName = attributeName
        }
    }
}
