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
    public struct ShipmentItem: Hashable, Sendable, JSON.Coded {
        @Named("orderItemId")
        public var orderItemId: String
        public var quantity: Int32
        @Named("unitPrice")
        public var unitPrice: Double
        public var fulfilment: Bol.Retailer.ShipmentItem.Fulfilment?
        public var offer: Bol.Retailer.ShipmentItem.Offer?
        public var product: Bol.Retailer.ShipmentItem.Product?
        @Named("quantityShipped")
        public var quantityShipped: Int32?
        public var commission: Double?

        public init(
            orderItemId: String,
            quantity: Int32,
            unitPrice: Double,
            fulfilment: Bol.Retailer.ShipmentItem.Fulfilment? = nil,
            offer: Bol.Retailer.ShipmentItem.Offer? = nil,
            product: Bol.Retailer.ShipmentItem.Product? = nil,
            quantityShipped: Int32? = nil,
            commission: Double? = nil
        ) {
            self.orderItemId = orderItemId
            self.quantity = quantity
            self.unitPrice = unitPrice
            self.fulfilment = fulfilment
            self.offer = offer
            self.product = product
            self.quantityShipped = quantityShipped
            self.commission = commission
        }
    }
}

extension Bol.Retailer.ShipmentItem.Fulfilment.Method {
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

extension Bol.Retailer.ShipmentItem.Fulfilment.DistributionParty {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RETAILER": .retailer
            case "BOL": .bol
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .retailer: "RETAILER"
        case .bol: "BOL"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.ShipmentItem.Fulfilment {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fbr
        case fbb
        case other(String)
    }
}

extension Bol.Retailer.ShipmentItem.Fulfilment {
    public enum DistributionParty: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retailer
        case bol
        case other(String)
    }
}

extension Bol.Retailer.ShipmentItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fulfilment: Hashable, Sendable, JSON.Coded {
        public var method: Bol.Retailer.ShipmentItem.Fulfilment.Method
        @Named("distributionParty")
        public var distributionParty: Bol.Retailer.ShipmentItem.Fulfilment.DistributionParty?
        @Named("latestDeliveryDate")
        public var latestDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            method: Bol.Retailer.ShipmentItem.Fulfilment.Method,
            distributionParty: Bol.Retailer.ShipmentItem.Fulfilment.DistributionParty? = nil,
            latestDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.method = method
            self.distributionParty = distributionParty
            self.latestDeliveryDate = latestDeliveryDate
        }
    }
}

extension Bol.Retailer.ShipmentItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Offer: Hashable, Sendable, JSON.Coded {
        @Named("offerId")
        public var offerId: String?
        public var reference: String?

        public init(offerId: String? = nil, reference: String? = nil) {
            self.offerId = offerId
            self.reference = reference
        }
    }
}

extension Bol.Retailer.ShipmentItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Product: Hashable, Sendable, JSON.Coded {
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
        public var title: String

        public init(ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>, title: String) {
            self.ean = ean
            self.title = title
        }
    }
}
