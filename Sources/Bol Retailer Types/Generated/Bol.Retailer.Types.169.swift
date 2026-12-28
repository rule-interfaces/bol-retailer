public import Coder
import Coder_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReducedOrderItem: Hashable, Sendable, JSON.Coded {
        @Named("orderItemId")
        public var orderItemId: String
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
        @Named("fulfilmentMethod")
        public var fulfilmentMethod: Bol.Retailer.ReducedOrderItem.FulfilmentMethod
        @Named("fulfilmentStatus")
        public var fulfilmentStatus: Bol.Retailer.ReducedOrderItem.FulfilmentStatus
        public var quantity: Int32
        @Named("quantityShipped")
        public var quantityShipped: Int32
        @Named("quantityCancelled")
        public var quantityCancelled: Int32
        @Named("cancellationRequest")
        public var cancellationRequest: Bool
        @Named("latestChangedDateTime")
        public var latestChangedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            orderItemId: String,
            ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>,
            fulfilmentMethod: Bol.Retailer.ReducedOrderItem.FulfilmentMethod,
            fulfilmentStatus: Bol.Retailer.ReducedOrderItem.FulfilmentStatus,
            quantity: Int32,
            quantityShipped: Int32,
            quantityCancelled: Int32,
            cancellationRequest: Bool,
            latestChangedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.orderItemId = orderItemId
            self.ean = ean
            self.fulfilmentMethod = fulfilmentMethod
            self.fulfilmentStatus = fulfilmentStatus
            self.quantity = quantity
            self.quantityShipped = quantityShipped
            self.quantityCancelled = quantityCancelled
            self.cancellationRequest = cancellationRequest
            self.latestChangedDateTime = latestChangedDateTime
        }
    }
}

extension Bol.Retailer.ReducedOrderItem.FulfilmentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FBR": .fbr
            case "FBB": .fbb
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fbr: "FBR"
        case .fbb: "FBB"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.ReducedOrderItem.FulfilmentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "HANDLED": .handled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .handled: "HANDLED"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.ReducedOrderItem {
    public enum FulfilmentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fbr
        case fbb
        case other(String)
    }
}

extension Bol.Retailer.ReducedOrderItem {
    public enum FulfilmentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case handled
        case other(String)
    }
}
