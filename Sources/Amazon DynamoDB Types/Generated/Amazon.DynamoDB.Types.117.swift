import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FailureException: Hashable, Sendable, JSON.Coded {
        @Named("ExceptionName")
        public var exceptionName: String?
        @Named("ExceptionDescription")
        public var exceptionDescription: String?

        public init(exceptionName: String? = nil, exceptionDescription: String? = nil) {
            self.exceptionName = exceptionName
            self.exceptionDescription = exceptionDescription
        }
    }
}
