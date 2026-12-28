import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductListFiltersResponse: Hashable, Sendable, JSON.Coded {
        @Named("categoryData")
        public var categoryData: Bol.Retailer.Categories
        @Named("filterRanges")
        public var filterRanges: [Bol.Retailer.FilterRanges]
        public var filters: [Bol.Retailer.Filters]

        public init(categoryData: Bol.Retailer.Categories, filterRanges: [Bol.Retailer.FilterRanges], filters: [Bol.Retailer.Filters]) {
            self.categoryData = categoryData
            self.filterRanges = filterRanges
            self.filters = filters
        }
    }
}
