import Coder_Macros
import JSON
import JSON_Macros

extension Amazon.DynamoDB.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    struct Explanation: JSON.Coded, Hashable, Sendable {
        @Named("__type")
        var type: String?
        @Named("Message")
        var message: String?
        @Named("message")
        var words: String?
        @Named("Item")
        var item: [String: Amazon.DynamoDB.AttributeValue]?
        @Named("CancellationReasons")
        var cancellations: [Amazon.DynamoDB.Failure.Cancellation.Reason]?
        @Named("ThrottlingReasons")
        var throttles: [Amazon.DynamoDB.Failure.Throttling.Reason]?
        @Named("throttlingReasons")
        var throttling: [Amazon.DynamoDB.Failure.Throttling.Reason]?

        init(
            type: String? = nil,
            message: String? = nil,
            words: String? = nil,
            item: [String: Amazon.DynamoDB.AttributeValue]? = nil,
            cancellations: [Amazon.DynamoDB.Failure.Cancellation.Reason]? = nil,
            throttles: [Amazon.DynamoDB.Failure.Throttling.Reason]? = nil,
            throttling: [Amazon.DynamoDB.Failure.Throttling.Reason]? = nil
        ) {
            self.type = type
            self.message = message
            self.words = words
            self.item = item
            self.cancellations = cancellations
            self.throttles = throttles
            self.throttling = throttling
        }
    }
}
