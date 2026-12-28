public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        @Named("pickupPoint")
        public var pickupPoint: Bool
        @Named("shipmentDetails")
        public var shipmentDetails: Bol.Retailer.ShipmentDetails
        @Named("orderItems")
        public var orderItems: [Bol.Retailer.OrderOrderItem]
        @Named("orderPlacedDateTime")
        public var orderPlacedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("billingDetails")
        public var billingDetails: Bol.Retailer.Order.BillingDetails?

        @inline(never)
        public init(
            orderId: String,
            pickupPoint: Bool,
            shipmentDetails: Bol.Retailer.ShipmentDetails,
            orderItems: [Bol.Retailer.OrderOrderItem],
            orderPlacedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            billingDetails: Bol.Retailer.Order.BillingDetails? = nil
        ) {
            self.orderId = orderId
            self.pickupPoint = pickupPoint
            self.shipmentDetails = shipmentDetails
            self.orderItems = orderItems
            self.orderPlacedDateTime = orderPlacedDateTime
            self.billingDetails = billingDetails
        }
    }
}

extension Bol.Retailer.Order.BillingDetails.Salutation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MALE": .male
            case "FEMALE": .female
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .male: "MALE"
        case .female: "FEMALE"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.Order.BillingDetails {
    public enum Salutation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case male
        case female
        case unknown
        case other(String)
    }
}

extension Bol.Retailer.Order {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingDetails: Hashable, Sendable, JSON.Coded {
        public var salutation: Bol.Retailer.Order.BillingDetails.Salutation
        @Named("firstName")
        public var firstName: String
        public var surname: String
        @Named("streetName")
        public var streetName: String
        @Named("houseNumber")
        public var houseNumber: String
        @Named("zipCode")
        public var zipCode: String
        public var city: String
        @Named("countryCode")
        public var countryCode: String
        public var email: String
        @Named("houseNumberExtension")
        public var houseNumberExtension: String?
        @Named("extraAddressInformation")
        public var extraAddressInformation: String?
        public var company: String?
        @Named("vatNumber")
        public var vatNumber: String?
        @Named("kvkNumber")
        public var kvkNumber: String?
        @Named("orderReference")
        public var orderReference: String?

        public init(
            salutation: Bol.Retailer.Order.BillingDetails.Salutation,
            firstName: String,
            surname: String,
            streetName: String,
            houseNumber: String,
            zipCode: String,
            city: String,
            countryCode: String,
            email: String,
            houseNumberExtension: String? = nil,
            extraAddressInformation: String? = nil,
            company: String? = nil,
            vatNumber: String? = nil,
            kvkNumber: String? = nil,
            orderReference: String? = nil
        ) {
            self.salutation = salutation
            self.firstName = firstName
            self.surname = surname
            self.streetName = streetName
            self.houseNumber = houseNumber
            self.zipCode = zipCode
            self.city = city
            self.countryCode = countryCode
            self.email = email
            self.houseNumberExtension = houseNumberExtension
            self.extraAddressInformation = extraAddressInformation
            self.company = company
            self.vatNumber = vatNumber
            self.kvkNumber = kvkNumber
            self.orderReference = orderReference
        }
    }
}
