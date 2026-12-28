public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attribute: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var values: [Bol.Retailer.AttributeValue]

        public init(id: String, values: [Bol.Retailer.AttributeValue]) {
            self.id = id
            self.values = values
        }
    }
}
