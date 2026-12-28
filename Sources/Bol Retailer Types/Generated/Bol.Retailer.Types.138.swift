import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceRequests: Hashable, Sendable, JSON.Coded {
        @Named("shipmentId")
        public var shipmentId: String
        public var status: String
        @Named("statusTransitions")
        public var statusTransitions: [Bol.Retailer.StatusTransitions]
        @Named("orderId")
        public var orderId: String?
        @Named("customerAccountNumber")
        public var customerAccountNumber: String?
        @Named("billingDetails")
        public var billingDetails: Bol.Retailer.InvoiceRequests.BillingDetails?
        public var products: [Bol.Retailer.InvoiceRequestsProducts]?

        public init(
            shipmentId: String,
            status: String,
            statusTransitions: [Bol.Retailer.StatusTransitions],
            orderId: String? = nil,
            customerAccountNumber: String? = nil,
            billingDetails: Bol.Retailer.InvoiceRequests.BillingDetails? = nil,
            products: [Bol.Retailer.InvoiceRequestsProducts]? = nil
        ) {
            self.shipmentId = shipmentId
            self.status = status
            self.statusTransitions = statusTransitions
            self.orderId = orderId
            self.customerAccountNumber = customerAccountNumber
            self.billingDetails = billingDetails
            self.products = products
        }
    }
}

extension Bol.Retailer.InvoiceRequests.BillingDetails.Salutation {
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

extension Bol.Retailer.InvoiceRequests.BillingDetails {
    public enum Salutation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case male
        case female
        case unknown
        case other(String)
    }
}

extension Bol.Retailer.InvoiceRequests {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingDetails: Hashable, Sendable, JSON.Coded {
        public var salutation: Bol.Retailer.InvoiceRequests.BillingDetails.Salutation
        @Named("firstName")
        public var firstName: String?
        public var surname: String?
        @Named("streetName")
        public var streetName: String?
        @Named("houseNumber")
        public var houseNumber: String?
        @Named("houseNumberExtension")
        public var houseNumberExtension: String?
        @Named("zipCode")
        public var zipCode: String?
        public var city: String?
        @Named("countryCode")
        public var countryCode: String?
        public var company: String?
        @Named("vatNumber")
        public var vatNumber: String?
        @Named("kvkNumber")
        public var kvkNumber: String?

        public init(
            salutation: Bol.Retailer.InvoiceRequests.BillingDetails.Salutation,
            firstName: String? = nil,
            surname: String? = nil,
            streetName: String? = nil,
            houseNumber: String? = nil,
            houseNumberExtension: String? = nil,
            zipCode: String? = nil,
            city: String? = nil,
            countryCode: String? = nil,
            company: String? = nil,
            vatNumber: String? = nil,
            kvkNumber: String? = nil
        ) {
            self.salutation = salutation
            self.firstName = firstName
            self.surname = surname
            self.streetName = streetName
            self.houseNumber = houseNumber
            self.houseNumberExtension = houseNumberExtension
            self.zipCode = zipCode
            self.city = city
            self.countryCode = countryCode
            self.company = company
            self.vatNumber = vatNumber
            self.kvkNumber = kvkNumber
        }
    }
}
