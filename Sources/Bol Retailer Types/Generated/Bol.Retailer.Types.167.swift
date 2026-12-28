import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        public var period: Bol.Retailer.PerformanceIndicatorPeriod
        public var norm: Bol.Retailer.Norm
        public var score: Bol.Retailer.Details.Score?

        public init(period: Bol.Retailer.PerformanceIndicatorPeriod, norm: Bol.Retailer.Norm, score: Bol.Retailer.Details.Score? = nil) {
            self.period = period
            self.norm = norm
            self.score = score
        }
    }
}

extension Bol.Retailer.Details {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Score: Hashable, Sendable, JSON.Coded {
        public var conforms: Bool
        public var numerator: Int32
        public var denominator: Int32
        public var value: Double
        @Named("distanceToNorm")
        public var distanceToNorm: Double

        public init(conforms: Bool, numerator: Int32, denominator: Int32, value: Double, distanceToNorm: Double) {
            self.conforms = conforms
            self.numerator = numerator
            self.denominator = denominator
            self.value = value
            self.distanceToNorm = distanceToNorm
        }
    }
}
