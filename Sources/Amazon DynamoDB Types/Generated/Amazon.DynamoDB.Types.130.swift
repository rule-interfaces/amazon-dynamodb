import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportSummary: Hashable, Sendable, JSON.Coded {
        @Named("ExportArn")
        public var exportArn: String?
        @Named("ExportStatus")
        public var exportStatus: Amazon.DynamoDB.ExportSummary.ExportStatus?
        @Named("ExportType")
        public var exportType: Amazon.DynamoDB.ExportSummary.ExportType?

        public init(exportArn: String? = nil, exportStatus: Amazon.DynamoDB.ExportSummary.ExportStatus? = nil, exportType: Amazon.DynamoDB.ExportSummary.ExportType? = nil) {
            self.exportArn = exportArn
            self.exportStatus = exportStatus
            self.exportType = exportType
        }
    }
}

extension Amazon.DynamoDB.ExportSummary.ExportStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_PROGRESS": .inProgress
            case "COMPLETED": .completed
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "IN_PROGRESS"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.ExportSummary.ExportType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FULL_EXPORT": .fullExport
            case "INCREMENTAL_EXPORT": .incrementalExport
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullExport: "FULL_EXPORT"
        case .incrementalExport: "INCREMENTAL_EXPORT"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.ExportSummary {
    public enum ExportStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case failed
        case other(String)
    }
}

extension Amazon.DynamoDB.ExportSummary {
    public enum ExportType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullExport
        case incrementalExport
        case other(String)
    }
}
