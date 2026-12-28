public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransportEvent: Hashable, Sendable, JSON.Coded {
        @Named("eventCode")
        public let eventCode: Bol.Retailer.TransportEvent.EventCode
        @Named("eventDateTime")
        public var eventDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(eventDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.eventDateTime = eventDateTime
            self.eventCode = .preAnnouncedAtTransporterInTransitDeliveredAtNeighboursDeliveredAtCustomerPickedUpAtPickUpPointAtPickUpPointReturnedToSenderInboundCollect
        }

        private init(eventCode: Bol.Retailer.TransportEvent.EventCode, eventDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.eventCode = eventCode
            self.eventDateTime = eventDateTime
        }
    }
}

extension Bol.Retailer.TransportEvent.EventCode {
    public var description: String { rawValue }
}

extension Bol.Retailer.TransportEvent {
    public enum EventCode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case preAnnouncedAtTransporterInTransitDeliveredAtNeighboursDeliveredAtCustomerPickedUpAtPickUpPointAtPickUpPointReturnedToSenderInboundCollect =
            "PRE_ANNOUNCED, AT_TRANSPORTER, IN_TRANSIT, DELIVERED_AT_NEIGHBOURS, DELIVERED_AT_CUSTOMER, PICKED_UP_AT_PICK_UP_POINT, AT_PICK_UP_POINT, RETURNED_TO_SENDER, INBOUND_COLLECT"
    }
}
