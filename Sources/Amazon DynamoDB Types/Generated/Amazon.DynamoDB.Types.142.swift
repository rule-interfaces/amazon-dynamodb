import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoScalingPolicyUpdate: Hashable, Sendable, JSON.Coded {
        @Named("TargetTrackingScalingPolicyConfiguration")
        public var targetTrackingScalingPolicyConfiguration: Amazon.DynamoDB.AutoScalingTargetTrackingScalingPolicyConfigurationUpdate
        @Named("PolicyName")
        public var policyName: String?

        public init(targetTrackingScalingPolicyConfiguration: Amazon.DynamoDB.AutoScalingTargetTrackingScalingPolicyConfigurationUpdate, policyName: String? = nil) {
            self.targetTrackingScalingPolicyConfiguration = targetTrackingScalingPolicyConfiguration
            self.policyName = policyName
        }
    }
}
