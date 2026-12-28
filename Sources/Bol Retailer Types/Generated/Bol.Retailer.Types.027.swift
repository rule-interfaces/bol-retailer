public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCategoriesResponse: Hashable, Sendable, JSON.Coded {
        public var categories: [Bol.Retailer.ProductCategory]

        public init(categories: [Bol.Retailer.ProductCategory]) {
            self.categories = categories
        }
    }
}
