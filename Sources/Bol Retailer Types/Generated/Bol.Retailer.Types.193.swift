import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackageRestrictions: Hashable, Sendable, JSON.Coded {
        @Named("maxWeight")
        public var maxWeight: String
        @Named("maxDimensions")
        public var maxDimensions: String

        public init(maxWeight: String, maxDimensions: String) {
            self.maxWeight = maxWeight
            self.maxDimensions = maxDimensions
        }
    }
}
