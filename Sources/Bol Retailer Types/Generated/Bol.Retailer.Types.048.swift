public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplenishmentResponse: Hashable, Sendable, JSON.Coded {
        @Named("replenishmentId")
        public var replenishmentId: String
        @Named("labelingByBol")
        public var labelingByBol: Bool
        public let state: Bol.Retailer.ReplenishmentResponse.State
        @Named("deliveryInformation")
        public var deliveryInformation: Bol.Retailer.DeliveryInformation
        @Named("loadCarriers")
        public var loadCarriers: [Bol.Retailer.LoadCarrier]
        public var lines: [Bol.Retailer.ReplenishmentLine]
        @Named("invalidLines")
        public var invalidLines: [Bol.Retailer.InvalidReplenishmentLine]
        @Named("stateTransitions")
        public var stateTransitions: [Bol.Retailer.StateTransition]
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var reference: String?
        @Named("pickupAppointment")
        public var pickupAppointment: Bol.Retailer.ReplenishmentResponse.PickupAppointment?
        @Named("numberOfLoadCarriers")
        public var numberOfLoadCarriers: Int32?

        public init(
            replenishmentId: String,
            labelingByBol: Bool,
            deliveryInformation: Bol.Retailer.DeliveryInformation,
            loadCarriers: [Bol.Retailer.LoadCarrier],
            lines: [Bol.Retailer.ReplenishmentLine],
            invalidLines: [Bol.Retailer.InvalidReplenishmentLine],
            stateTransitions: [Bol.Retailer.StateTransition],
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reference: String? = nil,
            pickupAppointment: Bol.Retailer.ReplenishmentResponse.PickupAppointment? = nil,
            numberOfLoadCarriers: Int32? = nil
        ) {
            self.replenishmentId = replenishmentId
            self.labelingByBol = labelingByBol
            self.deliveryInformation = deliveryInformation
            self.loadCarriers = loadCarriers
            self.lines = lines
            self.invalidLines = invalidLines
            self.stateTransitions = stateTransitions
            self.creationDateTime = creationDateTime
            self.reference = reference
            self.pickupAppointment = pickupAppointment
            self.numberOfLoadCarriers = numberOfLoadCarriers
            self.state = .announcedInTransitArrivedAtWhInProgressAtWhCancelledDone
        }

        private init(
            replenishmentId: String,
            labelingByBol: Bool,
            state: Bol.Retailer.ReplenishmentResponse.State,
            deliveryInformation: Bol.Retailer.DeliveryInformation,
            loadCarriers: [Bol.Retailer.LoadCarrier],
            lines: [Bol.Retailer.ReplenishmentLine],
            invalidLines: [Bol.Retailer.InvalidReplenishmentLine],
            stateTransitions: [Bol.Retailer.StateTransition],
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            reference: String?,
            pickupAppointment: Bol.Retailer.ReplenishmentResponse.PickupAppointment?,
            numberOfLoadCarriers: Int32?
        ) {
            self.replenishmentId = replenishmentId
            self.labelingByBol = labelingByBol
            self.state = state
            self.deliveryInformation = deliveryInformation
            self.loadCarriers = loadCarriers
            self.lines = lines
            self.invalidLines = invalidLines
            self.stateTransitions = stateTransitions
            self.creationDateTime = creationDateTime
            self.reference = reference
            self.pickupAppointment = pickupAppointment
            self.numberOfLoadCarriers = numberOfLoadCarriers
        }
    }
}

extension Bol.Retailer.ReplenishmentResponse.State {
    public var description: String { rawValue }
}

extension Bol.Retailer.ReplenishmentResponse {
    public enum State: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case announcedInTransitArrivedAtWhInProgressAtWhCancelledDone = "ANNOUNCED, IN_TRANSIT, ARRIVED_AT_WH, IN_PROGRESS_AT_WH, CANCELLED, DONE"
    }
}

extension Bol.Retailer.ReplenishmentResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PickupAppointment: Hashable, Sendable, JSON.Coded {
        public var address: Bol.Retailer.Address
        @Named("pickupTimeSlot")
        public var pickupTimeSlot: Bol.Retailer.ReplenishmentPickupTimeSlot
        @Named("commentToTransporter")
        public var commentToTransporter: String?
        @Named("pickupDateTime")
        public var pickupDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("cancellationReason")
        public var cancellationReason: String?

        public init(
            address: Bol.Retailer.Address,
            pickupTimeSlot: Bol.Retailer.ReplenishmentPickupTimeSlot,
            commentToTransporter: String? = nil,
            pickupDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            cancellationReason: String? = nil
        ) {
            self.address = address
            self.pickupTimeSlot = pickupTimeSlot
            self.commentToTransporter = commentToTransporter
            self.pickupDateTime = pickupDateTime
            self.cancellationReason = cancellationReason
        }
    }
}
