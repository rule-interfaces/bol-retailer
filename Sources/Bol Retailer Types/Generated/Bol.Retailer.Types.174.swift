import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterValues: Hashable, Sendable, JSON.Coded {
        @Named("filterValueId")
        public var filterValueId: String
        @Named("filterValueName")
        public var filterValueName: String?

        public init(filterValueId: String, filterValueName: String? = nil) {
            self.filterValueId = filterValueId
            self.filterValueName = filterValueName
        }
    }
}
