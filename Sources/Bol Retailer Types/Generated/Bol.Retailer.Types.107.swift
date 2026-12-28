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
    public struct OrderOrderItem: Hashable, Sendable, JSON.Coded {
        @Named("orderItemId")
        public var orderItemId: String
        @Named("cancellationRequest")
        public var cancellationRequest: Bool
        public var quantity: Int32
        @Named("quantityShipped")
        public var quantityShipped: Int32
        @Named("quantityCancelled")
        public var quantityCancelled: Int32
        @Named("unitPrice")
        public var unitPrice: Double
        @Named("totalPrice")
        public var totalPrice: Double
        public var discounts: [Bol.Retailer.Discount]
        public var commission: Double
        public var fulfilment: Bol.Retailer.OrderOrderItem.Fulfilment?
        public var offer: Bol.Retailer.OrderOrderItem.Offer?
        public var product: Bol.Retailer.OrderOrderItem.Product?
        @Named("additionalServices")
        public var additionalServices: [Bol.Retailer.AdditionalService]?
        @Named("latestChangedDateTime")
        public var latestChangedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            orderItemId: String,
            cancellationRequest: Bool,
            quantity: Int32,
            quantityShipped: Int32,
            quantityCancelled: Int32,
            unitPrice: Double,
            totalPrice: Double,
            discounts: [Bol.Retailer.Discount],
            commission: Double,
            fulfilment: Bol.Retailer.OrderOrderItem.Fulfilment? = nil,
            offer: Bol.Retailer.OrderOrderItem.Offer? = nil,
            product: Bol.Retailer.OrderOrderItem.Product? = nil,
            additionalServices: [Bol.Retailer.AdditionalService]? = nil,
            latestChangedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.orderItemId = orderItemId
            self.cancellationRequest = cancellationRequest
            self.quantity = quantity
            self.quantityShipped = quantityShipped
            self.quantityCancelled = quantityCancelled
            self.unitPrice = unitPrice
            self.totalPrice = totalPrice
            self.discounts = discounts
            self.commission = commission
            self.fulfilment = fulfilment
            self.offer = offer
            self.product = product
            self.additionalServices = additionalServices
            self.latestChangedDateTime = latestChangedDateTime
        }
    }
}

extension Bol.Retailer.OrderOrderItem.Fulfilment.DistributionParty {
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

extension Bol.Retailer.OrderOrderItem.Fulfilment.TimeFrameType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REGULAR": .regular
            case "EVENING": .evening
            case "APPOINTMENT": .appointment
            case "SAMEDAY": .sameday
            case "SUNDAY": .sunday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .regular: "REGULAR"
        case .evening: "EVENING"
        case .appointment: "APPOINTMENT"
        case .sameday: "SAMEDAY"
        case .sunday: "SUNDAY"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.OrderOrderItem.Fulfilment {
    public enum DistributionParty: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retailer
        case bol
        case other(String)
    }
}

extension Bol.Retailer.OrderOrderItem.Fulfilment {
    public enum TimeFrameType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regular
        case evening
        case appointment
        case sameday
        case sunday
        case other(String)
    }
}

extension Bol.Retailer.OrderOrderItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fulfilment: Hashable, Sendable, JSON.Coded {
        public var method: String
        @Named("timeFrameType")
        public var timeFrameType: Bol.Retailer.OrderOrderItem.Fulfilment.TimeFrameType
        @Named("distributionParty")
        public var distributionParty: Bol.Retailer.OrderOrderItem.Fulfilment.DistributionParty?
        @Named("latestDeliveryDate")
        public var latestDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("exactDeliveryDate")
        public var exactDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("expiryDate")
        public var expiryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            method: String,
            timeFrameType: Bol.Retailer.OrderOrderItem.Fulfilment.TimeFrameType,
            distributionParty: Bol.Retailer.OrderOrderItem.Fulfilment.DistributionParty? = nil,
            latestDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            exactDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            expiryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.method = method
            self.timeFrameType = timeFrameType
            self.distributionParty = distributionParty
            self.latestDeliveryDate = latestDeliveryDate
            self.exactDeliveryDate = exactDeliveryDate
            self.expiryDate = expiryDate
        }
    }
}

extension Bol.Retailer.OrderOrderItem {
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

extension Bol.Retailer.OrderOrderItem {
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
