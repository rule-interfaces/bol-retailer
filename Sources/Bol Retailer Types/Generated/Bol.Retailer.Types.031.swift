import Coder_Macros
public import Form
public import Form_Macros

extension Bol.Retailer {
    @Form(keys: .snake, arrays: .repeated)
    public struct ProductListFiltersRequestForm: Hashable, Sendable, Form.Coded {
        @Named("search-term")
        public var searchTerm: String?
        @Named("category-id")
        public var categoryId: String?
        public var search: String?
        public var category: String?

        public init(searchTerm: String? = nil, categoryId: String? = nil, search: String? = nil, category: String? = nil) {
            self.searchTerm = searchTerm
            self.categoryId = categoryId
            self.search = search
            self.category = category
        }
    }
}
