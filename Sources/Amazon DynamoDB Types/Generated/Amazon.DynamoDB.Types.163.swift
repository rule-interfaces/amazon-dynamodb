import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalTableWitnessDescription: Hashable, Sendable, JSON.Coded {
        @Named("RegionName")
        public var regionName: String?
        @Named("WitnessStatus")
        public var witnessStatus: Amazon.DynamoDB.GlobalTableWitnessDescription.WitnessStatus?

        public init(regionName: String? = nil, witnessStatus: Amazon.DynamoDB.GlobalTableWitnessDescription.WitnessStatus? = nil) {
            self.regionName = regionName
            self.witnessStatus = witnessStatus
        }
    }
}

extension Amazon.DynamoDB.GlobalTableWitnessDescription.WitnessStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATING": .creating
            case "DELETING": .deleting
            case "ACTIVE": .active
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creating: "CREATING"
        case .deleting: "DELETING"
        case .active: "ACTIVE"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.GlobalTableWitnessDescription {
    public enum WitnessStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case deleting
        case active
        case other(String)
    }
}
