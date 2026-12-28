public import Coder
import Coder_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReturnItem: Hashable, Sendable, JSON.Coded {
        @Named("rmaId")
        public var rmaId: String
        @Named("orderId")
        public var orderId: String
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
        public var title: String
        @Named("expectedQuantity")
        public var expectedQuantity: Int32
        @Named("returnReason")
        public var returnReason: Bol.Retailer.ReturnReason
        public var handled: Bool
        @Named("processingResults")
        public var processingResults: [Bol.Retailer.ReturnProcessingResult]
        @Named("trackAndTrace")
        public var trackAndTrace: String?
        @Named("transporterName")
        public var transporterName: String?
        @Named("customerDetails")
        public var customerDetails: Bol.Retailer.ReturnItem.CustomerDetails?

        public init(
            rmaId: String,
            orderId: String,
            ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>,
            title: String,
            expectedQuantity: Int32,
            returnReason: Bol.Retailer.ReturnReason,
            handled: Bool,
            processingResults: [Bol.Retailer.ReturnProcessingResult],
            trackAndTrace: String? = nil,
            transporterName: String? = nil,
            customerDetails: Bol.Retailer.ReturnItem.CustomerDetails? = nil
        ) {
            self.rmaId = rmaId
            self.orderId = orderId
            self.ean = ean
            self.title = title
            self.expectedQuantity = expectedQuantity
            self.returnReason = returnReason
            self.handled = handled
            self.processingResults = processingResults
            self.trackAndTrace = trackAndTrace
            self.transporterName = transporterName
            self.customerDetails = customerDetails
        }
    }
}

extension Bol.Retailer.ReturnItem.CustomerDetails.Salutation {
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

extension Bol.Retailer.ReturnItem.CustomerDetails {
    public enum Salutation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case male
        case female
        case unknown
        case other(String)
    }
}

extension Bol.Retailer.ReturnItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerDetails: Hashable, Sendable, JSON.Coded {
        public var salutation: Bol.Retailer.ReturnItem.CustomerDetails.Salutation
        @Named("firstName")
        public var firstName: String?
        public var surname: String?
        @Named("streetName")
        public var streetName: String?
        @Named("houseNumber")
        public var houseNumber: String?
        @Named("houseNumberExtension")
        public var houseNumberExtension: String?
        @Named("extraAddressInformation")
        public var extraAddressInformation: String?
        @Named("zipCode")
        public var zipCode: String?
        public var city: String?
        @Named("countryCode")
        public var countryCode: String?
        public var email: String?
        @Named("deliveryPhoneNumber")
        public var deliveryPhoneNumber: String?
        public var company: String?
        @Named("vatNumber")
        public var vatNumber: String?

        public init(
            salutation: Bol.Retailer.ReturnItem.CustomerDetails.Salutation,
            firstName: String? = nil,
            surname: String? = nil,
            streetName: String? = nil,
            houseNumber: String? = nil,
            houseNumberExtension: String? = nil,
            extraAddressInformation: String? = nil,
            zipCode: String? = nil,
            city: String? = nil,
            countryCode: String? = nil,
            email: String? = nil,
            deliveryPhoneNumber: String? = nil,
            company: String? = nil,
            vatNumber: String? = nil
        ) {
            self.salutation = salutation
            self.firstName = firstName
            self.surname = surname
            self.streetName = streetName
            self.houseNumber = houseNumber
            self.houseNumberExtension = houseNumberExtension
            self.extraAddressInformation = extraAddressInformation
            self.zipCode = zipCode
            self.city = city
            self.countryCode = countryCode
            self.email = email
            self.deliveryPhoneNumber = deliveryPhoneNumber
            self.company = company
            self.vatNumber = vatNumber
        }
    }
}
