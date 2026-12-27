import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.DynamoDB {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateGlobalTableWitnessGroupMemberAction: Hashable, Sendable, JSON.Coded {
        @Named("RegionName")
        public var regionName: String

        public init(regionName: String) {
            self.regionName = regionName
        }
    }
}
