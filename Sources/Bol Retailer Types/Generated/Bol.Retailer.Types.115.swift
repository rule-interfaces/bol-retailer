import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Category: Hashable, Sendable, JSON.Coded {
        @Named("categoryId")
        public var categoryId: String
        @Named("categoryName")
        public var categoryName: String
        public var subcategories: [Bol.Retailer.SubCategory]?

        public init(categoryId: String, categoryName: String, subcategories: [Bol.Retailer.SubCategory]? = nil) {
            self.categoryId = categoryId
            self.categoryName = categoryName
            self.subcategories = subcategories
        }
    }
}
