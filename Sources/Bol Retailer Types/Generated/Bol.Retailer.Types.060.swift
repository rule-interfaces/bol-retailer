import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryOptionsRequestOrderItem: Hashable, Sendable, JSON.Coded {
        @Named("orderItemId")
        public var orderItemId: String
        public var quantity: Int32?

        public init(orderItemId: String, quantity: Int32? = nil) {
            self.orderItemId = orderItemId
            self.quantity = quantity
        }
    }
}
