extension Amazon.DynamoDB.Failure {
    @frozen public struct Reason: Hashable, Sendable {
        public let code: String
        public let message: String?
        public let request: String?
        public let item: [String: Amazon.DynamoDB.AttributeValue]?
        public let cancellations: [CancellationReason]?
        public let throttles: [ThrottlingReason]?

        public init(
            code: String,
            message: String? = nil,
            request: String? = nil,
            item: [String: Amazon.DynamoDB.AttributeValue]? = nil,
            cancellations: [CancellationReason]? = nil,
            throttles: [ThrottlingReason]? = nil
        ) {
            self.code = code
            self.message = message
            self.request = request
            self.item = item
            self.cancellations = cancellations
            self.throttles = throttles
        }
    }
}
