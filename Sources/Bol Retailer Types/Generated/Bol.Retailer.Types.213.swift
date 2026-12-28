import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductDestinationAddress: Hashable, Sendable, JSON.Coded {
        @Named("streetName")
        public var streetName: String
        @Named("houseNumber")
        public var houseNumber: Int32
        @Named("zipCode")
        public var zipCode: String
        public var city: String
        @Named("countryCode")
        public var countryCode: String
        @Named("attentionOf")
        public var attentionOf: String
        @Named("houseNumberExtension")
        public var houseNumberExtension: String?

        public init(streetName: String, houseNumber: Int32, zipCode: String, city: String, countryCode: String, attentionOf: String, houseNumberExtension: String? = nil) {
            self.streetName = streetName
            self.houseNumber = houseNumber
            self.zipCode = zipCode
            self.city = city
            self.countryCode = countryCode
            self.attentionOf = attentionOf
            self.houseNumberExtension = houseNumberExtension
        }
    }
}
