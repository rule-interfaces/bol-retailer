public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Promotions: Hashable, Sendable, JSON.Coded {
        public var promotions: [Bol.Retailer.ReducedPromotion]?

        public init(promotions: [Bol.Retailer.ReducedPromotion]? = nil) {
            self.promotions = promotions
        }
    }
}
