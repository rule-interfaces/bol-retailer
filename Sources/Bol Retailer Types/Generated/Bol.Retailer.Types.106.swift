import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentDetails: Hashable, Sendable, JSON.Coded {
        public var salutation: Bol.Retailer.ShipmentDetails.Salutation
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
            salutation: Bol.Retailer.ShipmentDetails.Salutation,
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

extension Bol.Retailer.ShipmentDetails.Salutation {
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

extension Bol.Retailer.ShipmentDetails {
    public enum Salutation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case male
        case female
        case unknown
        case other(String)
    }
}
