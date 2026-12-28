public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubCategory: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var subcategories: [Bol.Retailer.SubCategory]?

        public init(id: String? = nil, name: String? = nil, subcategories: [Bol.Retailer.SubCategory]? = nil) {
            self.id = id
            self.name = name
            self.subcategories = subcategories
        }
    }
}
