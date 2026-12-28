public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductListProduct: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var eans: [Bol.Retailer.ProductListProductEan]

        public init(title: String, eans: [Bol.Retailer.ProductListProductEan]) {
            self.title = title
            self.eans = eans
        }
    }
}
