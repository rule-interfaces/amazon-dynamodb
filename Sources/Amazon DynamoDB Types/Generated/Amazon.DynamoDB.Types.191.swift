import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoScalingTargetTrackingScalingPolicyConfigurationDescription: Hashable, Sendable, JSON.Coded {
        @Named("TargetValue")
        public var targetValue: Double
        @Named("DisableScaleIn")
        public var disableScaleIn: Bool?
        @Named("ScaleInCooldown")
        public var scaleInCooldown: Int32?
        @Named("ScaleOutCooldown")
        public var scaleOutCooldown: Int32?

        public init(targetValue: Double, disableScaleIn: Bool? = nil, scaleInCooldown: Int32? = nil, scaleOutCooldown: Int32? = nil) {
            self.targetValue = targetValue
            self.disableScaleIn = disableScaleIn
            self.scaleInCooldown = scaleInCooldown
            self.scaleOutCooldown = scaleOutCooldown
        }
    }
}
