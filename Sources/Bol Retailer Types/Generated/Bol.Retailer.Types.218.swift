import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommissionDateRate: Hashable, Sendable, JSON.Coded {
        public var condition: String
        @Named("priceRanges")
        public var priceRanges: [Bol.Retailer.CommissionPriceRange]

        public init(condition: String, priceRanges: [Bol.Retailer.CommissionPriceRange]) {
            self.condition = condition
            self.priceRanges = priceRanges
        }
    }
}
