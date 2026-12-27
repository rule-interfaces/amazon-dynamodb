import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableClassSummary: Hashable, Sendable, JSON.Coded {
        @Named("TableClass")
        public var tableClass: Amazon.DynamoDB.TableClassSummary.TableClass?
        @Named("LastUpdateDateTime")
        public var lastUpdateDateTime: Double?

        public init(tableClass: Amazon.DynamoDB.TableClassSummary.TableClass? = nil, lastUpdateDateTime: Double? = nil) {
            self.tableClass = tableClass
            self.lastUpdateDateTime = lastUpdateDateTime
        }
    }
}

extension Amazon.DynamoDB.TableClassSummary.TableClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "STANDARD_INFREQUENT_ACCESS": .standardInfrequentAccess
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .standardInfrequentAccess: "STANDARD_INFREQUENT_ACCESS"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.TableClassSummary {
    public enum TableClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case standardInfrequentAccess
        case other(String)
    }
}
