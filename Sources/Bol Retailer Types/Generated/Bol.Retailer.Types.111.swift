import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterRanges: Hashable, Sendable, JSON.Coded {
        @Named("rangeId")
        public var rangeId: String
        @Named("rangeName")
        public var rangeName: String
        public var min: Double
        public var max: Double
        public var unit: String

        public init(rangeId: String, rangeName: String, min: Double, max: Double, unit: String) {
            self.rangeId = rangeId
            self.rangeName = rangeName
            self.min = min
            self.max = max
            self.unit = unit
        }
    }
}
