import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        @Named("filterName")
        public var filterName: String
        @Named("filterValues")
        public var filterValues: [Bol.Retailer.FilterValues]

        public init(filterName: String, filterValues: [Bol.Retailer.FilterValues]) {
            self.filterName = filterName
            self.filterValues = filterValues
        }
    }
}
