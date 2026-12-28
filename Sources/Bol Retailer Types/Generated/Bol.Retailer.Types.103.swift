import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedSearchTerm: Hashable, Sendable, JSON.Coded {
        public var total: Int32
        @Named("searchTerm")
        public var searchTerm: String

        public init(total: Int32, searchTerm: String) {
            self.total = total
            self.searchTerm = searchTerm
        }
    }
}
