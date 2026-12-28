public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReducedOrders: Hashable, Sendable, JSON.Coded {
        public var orders: [Bol.Retailer.ReducedOrder]

        public init(orders: [Bol.Retailer.ReducedOrder]) {
            self.orders = orders
        }
    }
}
