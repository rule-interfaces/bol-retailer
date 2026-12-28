import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommissionPriceRange: Hashable, Sendable, JSON.Coded {
        public var range: Bol.Retailer.CommissionRange
        @Named("fixedAmount")
        public var fixedAmount: Double
        public var percentage: Double
        @Named("reductionApplied")
        public var reductionApplied: Bool

        public init(range: Bol.Retailer.CommissionRange, fixedAmount: Double, percentage: Double, reductionApplied: Bool) {
            self.range = range
            self.fixedAmount = fixedAmount
            self.percentage = percentage
            self.reductionApplied = reductionApplied
        }
    }
}
