public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipment: Hashable, Sendable, JSON.Coded {
        @Named("shipmentId")
        public var shipmentId: String
        @Named("shipmentReference")
        public var shipmentReference: String
        public var order: Bol.Retailer.ShipmentOrder
        @Named("shipmentItems")
        public var shipmentItems: [Bol.Retailer.ShipmentItem]
        @Named("shipmentDateTime")
        public var shipmentDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("pickupPoint")
        public var pickupPoint: Bool?
        @Named("shipmentDetails")
        public var shipmentDetails: Bol.Retailer.Shipment.ShipmentDetails?
        @Named("billingDetails")
        public var billingDetails: Bol.Retailer.Shipment.BillingDetails?
        public var transport: Bol.Retailer.Shipment.Transport?

        @inline(never)
        public init(
            shipmentId: String,
            shipmentReference: String,
            order: Bol.Retailer.ShipmentOrder,
            shipmentItems: [Bol.Retailer.ShipmentItem],
            shipmentDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pickupPoint: Bool? = nil,
            shipmentDetails: Bol.Retailer.Shipment.ShipmentDetails? = nil,
            billingDetails: Bol.Retailer.Shipment.BillingDetails? = nil,
            transport: Bol.Retailer.Shipment.Transport? = nil
        ) {
            self.shipmentId = shipmentId
            self.shipmentReference = shipmentReference
            self.order = order
            self.shipmentItems = shipmentItems
            self.shipmentDateTime = shipmentDateTime
            self.pickupPoint = pickupPoint
            self.shipmentDetails = shipmentDetails
            self.billingDetails = billingDetails
            self.transport = transport
        }
    }
}

extension Bol.Retailer.Shipment.ShipmentDetails.Salutation {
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

extension Bol.Retailer.Shipment.ShipmentDetails {
    public enum Salutation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case male
        case female
        case unknown
        case other(String)
    }
}

extension Bol.Retailer.Shipment.BillingDetails.Salutation {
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

extension Bol.Retailer.Shipment.BillingDetails {
    public enum Salutation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case male
        case female
        case unknown
        case other(String)
    }
}

extension Bol.Retailer.Shipment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentDetails: Hashable, Sendable, JSON.Coded {
        public var salutation: Bol.Retailer.Shipment.ShipmentDetails.Salutation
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
        @Named("pickupPointName")
        public var pickupPointName: String?
        @Named("houseNumberExtension")
        public var houseNumberExtension: String?
        @Named("extraAddressInformation")
        public var extraAddressInformation: String?
        public var email: String?
        public var company: String?
        @Named("deliveryPhoneNumber")
        public var deliveryPhoneNumber: String?
        public var language: String?

        public init(
            salutation: Bol.Retailer.Shipment.ShipmentDetails.Salutation,
            firstName: String,
            surname: String,
            streetName: String,
            houseNumber: String,
            zipCode: String,
            city: String,
            countryCode: String,
            pickupPointName: String? = nil,
            houseNumberExtension: String? = nil,
            extraAddressInformation: String? = nil,
            email: String? = nil,
            company: String? = nil,
            deliveryPhoneNumber: String? = nil,
            language: String? = nil
        ) {
            self.salutation = salutation
            self.firstName = firstName
            self.surname = surname
            self.streetName = streetName
            self.houseNumber = houseNumber
            self.zipCode = zipCode
            self.city = city
            self.countryCode = countryCode
            self.pickupPointName = pickupPointName
            self.houseNumberExtension = houseNumberExtension
            self.extraAddressInformation = extraAddressInformation
            self.email = email
            self.company = company
            self.deliveryPhoneNumber = deliveryPhoneNumber
            self.language = language
        }
    }
}

extension Bol.Retailer.Shipment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingDetails: Hashable, Sendable, JSON.Coded {
        public var salutation: Bol.Retailer.Shipment.BillingDetails.Salutation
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
            salutation: Bol.Retailer.Shipment.BillingDetails.Salutation,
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

extension Bol.Retailer.Shipment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transport: Hashable, Sendable, JSON.Coded {
        @Named("transportId")
        public var transportId: String?
        @Named("transporterCode")
        public var transporterCode: String?
        @Named("trackAndTrace")
        public var trackAndTrace: String?
        @Named("shippingLabelId")
        public var shippingLabelId: String?
        @Named("transportEvents")
        public var transportEvents: [Bol.Retailer.TransportEvent]?

        public init(transportId: String? = nil, transporterCode: String? = nil, trackAndTrace: String? = nil, shippingLabelId: String? = nil, transportEvents: [Bol.Retailer.TransportEvent]? = nil) {
            self.transportId = transportId
            self.transporterCode = transporterCode
            self.trackAndTrace = trackAndTrace
            self.shippingLabelId = shippingLabelId
            self.transportEvents = transportEvents
        }
    }
}
