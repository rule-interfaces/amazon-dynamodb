import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PointInTimeRecoverySpecification: Hashable, Sendable, JSON.Coded {
        @Named("PointInTimeRecoveryEnabled")
        public var pointInTimeRecoveryEnabled: Bool
        @Named("RecoveryPeriodInDays")
        public var recoveryPeriodInDays: Int32?

        public init(pointInTimeRecoveryEnabled: Bool, recoveryPeriodInDays: Int32? = nil) {
            self.pointInTimeRecoveryEnabled = pointInTimeRecoveryEnabled
            self.recoveryPeriodInDays = recoveryPeriodInDays
        }
    }
}
