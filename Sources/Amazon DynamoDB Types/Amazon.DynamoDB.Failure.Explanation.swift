import Coder_Macros
import JSON
import JSON_Macros
import Product_Macro

extension Amazon.DynamoDB.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @Memberwise
    struct Explanation: JSON.Coded, Hashable, Sendable {
        @Named("__type")
        var type: String? = nil
        @Named("Message")
        var message: String? = nil
        @Named("message")
        var words: String? = nil
        @Named("Item")
        var item: [String: Amazon.DynamoDB.AttributeValue]? = nil
        @Named("CancellationReasons")
        var cancellations: [Amazon.DynamoDB.Failure.Cancellation.Reason]? = nil
        @Named("ThrottlingReasons")
        var throttles: [Amazon.DynamoDB.Failure.Throttling.Reason]? = nil
        @Named("throttlingReasons")
        var throttling: [Amazon.DynamoDB.Failure.Throttling.Reason]? = nil
    }
}
