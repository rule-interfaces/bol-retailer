import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductListFilterRange: Hashable, Sendable, JSON.Coded {
        @Named("rangeId")
        public var rangeId: String
        public var min: Double
        public var max: Double

        public init(rangeId: String, min: Double, max: Double) {
            self.rangeId = rangeId
            self.min = min
            self.max = max
        }
    }
}
