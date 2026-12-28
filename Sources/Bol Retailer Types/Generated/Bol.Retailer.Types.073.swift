public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Products: Hashable, Sendable, JSON.Coded {
        public var products: [Bol.Retailer.PromotionProduct]

        public init(products: [Bol.Retailer.PromotionProduct]) {
            self.products = products
        }
    }
}
