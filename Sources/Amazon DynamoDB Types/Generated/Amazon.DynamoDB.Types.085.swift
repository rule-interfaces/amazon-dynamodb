import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoScalingSettingsUpdate: Hashable, Sendable, JSON.Coded {
        @Named("MinimumUnits")
        public var minimumUnits: Int64?
        @Named("MaximumUnits")
        public var maximumUnits: Int64?
        @Named("AutoScalingDisabled")
        public var autoScalingDisabled: Bool?
        @Named("AutoScalingRoleArn")
        public var autoScalingRoleArn: String?
        @Named("ScalingPolicyUpdate")
        public var scalingPolicyUpdate: Amazon.DynamoDB.AutoScalingPolicyUpdate?

        public init(
            minimumUnits: Int64? = nil,
            maximumUnits: Int64? = nil,
            autoScalingDisabled: Bool? = nil,
            autoScalingRoleArn: String? = nil,
            scalingPolicyUpdate: Amazon.DynamoDB.AutoScalingPolicyUpdate? = nil
        ) {
            self.minimumUnits = minimumUnits
            self.maximumUnits = maximumUnits
            self.autoScalingDisabled = autoScalingDisabled
            self.autoScalingRoleArn = autoScalingRoleArn
            self.scalingPolicyUpdate = scalingPolicyUpdate
        }
    }
}
