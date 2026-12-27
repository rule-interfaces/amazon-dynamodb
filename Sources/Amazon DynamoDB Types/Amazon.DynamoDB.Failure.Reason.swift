extension Amazon.DynamoDB.Failure {
    @frozen public struct Reason: Hashable, Sendable {
        public let code: String
        public let message: String?
        public let request: String?
        public let item: [String: Amazon.DynamoDB.AttributeValue]?
        public let cancellations: [Cancellation.Reason]?
        public let throttles: [Throttling.Reason]?

        public init(
            code: String,
            message: String? = nil,
            request: String? = nil,
            item: [String: Amazon.DynamoDB.AttributeValue]? = nil,
            cancellations: [Cancellation.Reason]? = nil,
            throttles: [Throttling.Reason]? = nil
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
