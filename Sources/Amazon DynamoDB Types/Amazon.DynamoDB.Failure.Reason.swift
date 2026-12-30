public import Product_Macro

extension Amazon.DynamoDB.Failure {
    @Memberwise
    @frozen public struct Reason: Hashable, Sendable {
        public let code: String
        @Default(nil)
        public let message: String?
        @Default(nil)
        public let request: String?
        @Default(nil)
        public let item: [String: Amazon.DynamoDB.AttributeValue]?
        @Default(nil)
        public let cancellations: [Cancellation.Reason]?
        @Default(nil)
        public let throttles: [Throttling.Reason]?
    }
}
