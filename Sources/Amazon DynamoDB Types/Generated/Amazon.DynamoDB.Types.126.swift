import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsvOptions: Hashable, Sendable, JSON.Coded {
        @Named("Delimiter")
        public var delimiter: String?
        @Named("HeaderList")
        public var headerList: [String]?

        public init(delimiter: String? = nil, headerList: [String]? = nil) {
            self.delimiter = delimiter
            self.headerList = headerList
        }
    }
}
