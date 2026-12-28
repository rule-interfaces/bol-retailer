import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductListFilterValue: Hashable, Sendable, JSON.Coded {
        @Named("filterValueId")
        public var filterValueId: String

        public init(filterValueId: String) {
            self.filterValueId = filterValueId
        }
    }
}
