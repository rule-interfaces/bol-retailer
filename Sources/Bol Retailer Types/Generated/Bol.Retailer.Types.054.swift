public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReturnsResponse: Hashable, Sendable, JSON.Coded {
        public var returns: [Bol.Retailer.ReducedReturn]

        public init(returns: [Bol.Retailer.ReducedReturn]) {
            self.returns = returns
        }
    }
}
