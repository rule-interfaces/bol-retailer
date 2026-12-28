import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QualityScore: Hashable, Sendable, JSON.Coded {
        @Named("yearWeek")
        public var yearWeek: String
        public var score: Int32
        @Named("shippingMethodScores")
        public var shippingMethodScores: [Bol.Retailer.ShippingMethodScore]

        public init(yearWeek: String, score: Int32, shippingMethodScores: [Bol.Retailer.ShippingMethodScore]) {
            self.yearWeek = yearWeek
            self.score = score
            self.shippingMethodScores = shippingMethodScores
        }
    }
}
