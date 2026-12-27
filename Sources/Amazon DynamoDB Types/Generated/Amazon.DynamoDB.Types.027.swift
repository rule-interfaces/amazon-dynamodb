import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteResourcePolicyOutput: Hashable, Sendable, JSON.Coded {
        @Named("RevisionId")
        public var revisionId: String?

        public init(revisionId: String? = nil) {
            self.revisionId = revisionId
        }
    }
}
