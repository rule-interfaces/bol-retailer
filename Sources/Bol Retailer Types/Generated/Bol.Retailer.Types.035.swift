public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductPlacementResponse: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var categories: [Bol.Retailer.Category]

        public init(url: String, categories: [Bol.Retailer.Category]) {
            self.url = url
            self.categories = categories
        }
    }
}
