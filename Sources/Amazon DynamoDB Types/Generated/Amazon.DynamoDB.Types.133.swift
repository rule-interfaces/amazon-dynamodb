import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorCapacity: Hashable, Sendable, JSON.Coded {
        @Named("VectorSearchRequestBytes")
        public var vectorSearchRequestBytes: Double?
        @Named("VectorWriteRequestBytes")
        public var vectorWriteRequestBytes: Double?

        public init(vectorSearchRequestBytes: Double? = nil, vectorWriteRequestBytes: Double? = nil) {
            self.vectorSearchRequestBytes = vectorSearchRequestBytes
            self.vectorWriteRequestBytes = vectorWriteRequestBytes
        }
    }
}
