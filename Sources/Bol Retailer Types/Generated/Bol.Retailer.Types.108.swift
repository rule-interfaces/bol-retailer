import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCategory: Hashable, Sendable, JSON.Coded {
        @Named("categoryId")
        public var categoryId: String
        @Named("categoryName")
        public var categoryName: String
        public var order: Int32?
        public var subcategories: [Bol.Retailer.ProductCategory]?

        public init(categoryId: String, categoryName: String, order: Int32? = nil, subcategories: [Bol.Retailer.ProductCategory]? = nil) {
            self.categoryId = categoryId
            self.categoryName = categoryName
            self.order = order
            self.subcategories = subcategories
        }
    }
}
