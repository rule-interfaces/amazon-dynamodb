import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalSecondaryIndexWarmThroughputDescription: Hashable, Sendable, JSON.Coded {
        @Named("ReadUnitsPerSecond")
        public var readUnitsPerSecond: Int64?
        @Named("WriteUnitsPerSecond")
        public var writeUnitsPerSecond: Int64?
        @Named("Status")
        public var status: Amazon.DynamoDB.GlobalSecondaryIndexWarmThroughputDescription.Status?

        public init(readUnitsPerSecond: Int64? = nil, writeUnitsPerSecond: Int64? = nil, status: Amazon.DynamoDB.GlobalSecondaryIndexWarmThroughputDescription.Status? = nil) {
            self.readUnitsPerSecond = readUnitsPerSecond
            self.writeUnitsPerSecond = writeUnitsPerSecond
            self.status = status
        }
    }
}

extension Amazon.DynamoDB.GlobalSecondaryIndexWarmThroughputDescription.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATING": .creating
            case "UPDATING": .updating
            case "DELETING": .deleting
            case "ACTIVE": .active
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creating: "CREATING"
        case .updating: "UPDATING"
        case .deleting: "DELETING"
        case .active: "ACTIVE"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.GlobalSecondaryIndexWarmThroughputDescription {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case updating
        case deleting
        case active
        case other(String)
    }
}
