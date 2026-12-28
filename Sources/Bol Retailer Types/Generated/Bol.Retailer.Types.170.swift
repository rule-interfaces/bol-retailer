public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discount: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var amount: Double

        public init(title: String, amount: Double) {
            self.title = title
            self.amount = amount
        }
    }
}
