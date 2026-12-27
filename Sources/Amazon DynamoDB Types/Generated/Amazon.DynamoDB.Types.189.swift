import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoScalingPolicyDescription: Hashable, Sendable, JSON.Coded {
        @Named("PolicyName")
        public var policyName: String?
        @Named("TargetTrackingScalingPolicyConfiguration")
        public var targetTrackingScalingPolicyConfiguration: Amazon.DynamoDB.AutoScalingTargetTrackingScalingPolicyConfigurationDescription?

        public init(policyName: String? = nil, targetTrackingScalingPolicyConfiguration: Amazon.DynamoDB.AutoScalingTargetTrackingScalingPolicyConfigurationDescription? = nil) {
            self.policyName = policyName
            self.targetTrackingScalingPolicyConfiguration = targetTrackingScalingPolicyConfiguration
        }
    }
}
