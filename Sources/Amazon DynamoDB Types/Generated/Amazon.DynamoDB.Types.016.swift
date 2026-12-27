import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamSpecification: Hashable, Sendable, JSON.Coded {
        @Named("StreamEnabled")
        public var streamEnabled: Bool
        @Named("StreamViewType")
        public var streamViewType: Amazon.DynamoDB.StreamSpecification.StreamViewType?

        public init(streamEnabled: Bool, streamViewType: Amazon.DynamoDB.StreamSpecification.StreamViewType? = nil) {
            self.streamEnabled = streamEnabled
            self.streamViewType = streamViewType
        }
    }
}

extension Amazon.DynamoDB.StreamSpecification.StreamViewType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NEW_IMAGE": .newImage
            case "OLD_IMAGE": .oldImage
            case "NEW_AND_OLD_IMAGES": .newAndOldImages
            case "KEYS_ONLY": .keysOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .newImage: "NEW_IMAGE"
        case .oldImage: "OLD_IMAGE"
        case .newAndOldImages: "NEW_AND_OLD_IMAGES"
        case .keysOnly: "KEYS_ONLY"
        case .other(let value): value
        }
    }
}

extension Amazon.DynamoDB.StreamSpecification {
    public enum StreamViewType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case newImage
        case oldImage
        case newAndOldImages
        case keysOnly
        case other(String)
    }
}
