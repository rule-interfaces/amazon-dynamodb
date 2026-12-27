import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportTableToPointInTimeOutput: Hashable, Sendable, JSON.Coded {
        @Named("ExportDescription")
        public var exportDescription: Amazon.DynamoDB.ExportDescription?

        public init(exportDescription: Amazon.DynamoDB.ExportDescription? = nil) {
            self.exportDescription = exportDescription
        }
    }
}
