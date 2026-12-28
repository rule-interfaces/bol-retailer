public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReducedShipment: Hashable, Sendable, JSON.Coded {
        @Named("shipmentId")
        public var shipmentId: String
        @Named("shipmentReference")
        public var shipmentReference: String
        public var order: Bol.Retailer.ReducedShipmentOrder
        @Named("shipmentItems")
        public var shipmentItems: [Bol.Retailer.ReducedShipmentItem]
        public var transport: Bol.Retailer.ReducedTransport
        @Named("shipmentDateTime")
        public var shipmentDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            shipmentId: String,
            shipmentReference: String,
            order: Bol.Retailer.ReducedShipmentOrder,
            shipmentItems: [Bol.Retailer.ReducedShipmentItem],
            transport: Bol.Retailer.ReducedTransport,
            shipmentDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.shipmentId = shipmentId
            self.shipmentReference = shipmentReference
            self.order = order
            self.shipmentItems = shipmentItems
            self.transport = transport
            self.shipmentDateTime = shipmentDateTime
        }
    }
}
