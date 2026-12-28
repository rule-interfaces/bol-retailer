public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReducedShipmentOrder: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        @Named("orderPlacedDateTime")
        public var orderPlacedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(orderId: String, orderPlacedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.orderId = orderId
            self.orderPlacedDateTime = orderPlacedDateTime
        }
    }
}
