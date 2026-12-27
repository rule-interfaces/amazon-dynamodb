import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputFormatOptions: Hashable, Sendable, JSON.Coded {
        @Named("Csv")
        public var csv: Amazon.DynamoDB.CsvOptions?

        public init(csv: Amazon.DynamoDB.CsvOptions? = nil) {
            self.csv = csv
        }
    }
}
