public import Coder
import Coder_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferResponse: Hashable, Sendable, JSON.Coded {
        @Named("offerId")
        public var offerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("lastModifiedDateTime")
        public var lastModifiedDateTime: String
        @Named("onHoldByRetailer")
        public var onHoldByRetailer: Bool
        public var condition: Bol.Retailer.Condition
        public var pricing: Bol.Retailer.Pricing
        public var fulfilment: Bol.Retailer.Fulfilment
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>?
        public var reference: String?
        @Named("economicOperatorId")
        public var economicOperatorId: String?
        @Named("unknownProductTitle")
        public var unknownProductTitle: String?
        public var stock: Bol.Retailer.Stock?
        @Named("countryAvailabilities")
        public var countryAvailabilities: [Bol.Retailer.CountryAvailability]?
        public var product: Bol.Retailer.Product?

        public init(
            offerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            lastModifiedDateTime: String,
            onHoldByRetailer: Bool,
            condition: Bol.Retailer.Condition,
            pricing: Bol.Retailer.Pricing,
            fulfilment: Bol.Retailer.Fulfilment,
            ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>? = nil,
            reference: String? = nil,
            economicOperatorId: String? = nil,
            unknownProductTitle: String? = nil,
            stock: Bol.Retailer.Stock? = nil,
            countryAvailabilities: [Bol.Retailer.CountryAvailability]? = nil,
            product: Bol.Retailer.Product? = nil
        ) {
            self.offerId = offerId
            self.lastModifiedDateTime = lastModifiedDateTime
            self.onHoldByRetailer = onHoldByRetailer
            self.condition = condition
            self.pricing = pricing
            self.fulfilment = fulfilment
            self.ean = ean
            self.reference = reference
            self.economicOperatorId = economicOperatorId
            self.unknownProductTitle = unknownProductTitle
            self.stock = stock
            self.countryAvailabilities = countryAvailabilities
            self.product = product
        }
    }
}
