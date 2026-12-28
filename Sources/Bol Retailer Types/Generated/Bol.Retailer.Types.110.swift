import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Categories: Hashable, Sendable, JSON.Coded {
        @Named("categoryName")
        public var categoryName: String
        @Named("categoryValues")
        public var categoryValues: [Bol.Retailer.CategoryValues]

        public init(categoryName: String, categoryValues: [Bol.Retailer.CategoryValues]) {
            self.categoryName = categoryName
            self.categoryValues = categoryValues
        }
    }
}
