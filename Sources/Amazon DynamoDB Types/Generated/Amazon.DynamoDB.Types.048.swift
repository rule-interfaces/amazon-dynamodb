import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncrementalExportSpecification: Hashable, Sendable, JSON.Coded {
        @Named("ExportFromTime")
        public var exportFromTime: Double?
        @Named("ExportToTime")
        public var exportToTime: Double?
        @Named("ExportViewType")
        public var exportViewType: Amazon.DynamoDB.IncrementalExportSpecification.ExportViewType?

        public init(exportFromTime: Double? = nil, exportToTime: Double? = nil, exportViewType: Amazon.DynamoDB.IncrementalExportSpecification.ExportViewType? = nil) {
            self.exportFromTime = exportFromTime
            self.exportToTime = exportToTime
            self.exportViewType = exportViewType
        }
    }
}

extension Amazon.DynamoDB.IncrementalExportSpecification.ExportViewType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NEW_IMAGE": .newImage
            case "NEW_AND_OLD_IMAGES": .newAndOldImages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .newImage: "NEW_IMAGE"
        case .newAndOldImages: "NEW_AND_OLD_IMAGES"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.IncrementalExportSpecification {
    public enum ExportViewType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case newImage
        case newAndOldImages
        case other(String)
    }
}
