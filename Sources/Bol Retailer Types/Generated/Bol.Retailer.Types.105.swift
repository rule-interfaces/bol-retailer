public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReducedOrder: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        @Named("orderItems")
        public var orderItems: [Bol.Retailer.ReducedOrderItem]
        @Named("orderPlacedDateTime")
        public var orderPlacedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(orderId: String, orderItems: [Bol.Retailer.ReducedOrderItem], orderPlacedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.orderId = orderId
            self.orderItems = orderItems
            self.orderPlacedDateTime = orderPlacedDateTime
        }
    }
}
