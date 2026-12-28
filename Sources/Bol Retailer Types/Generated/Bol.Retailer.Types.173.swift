import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CategoryValues: Hashable, Sendable, JSON.Coded {
        @Named("categoryValueId")
        public var categoryValueId: String?
        @Named("categoryValueName")
        public var categoryValueName: String?

        public init(categoryValueId: String? = nil, categoryValueName: String? = nil) {
            self.categoryValueId = categoryValueId
            self.categoryValueName = categoryValueName
        }
    }
}
