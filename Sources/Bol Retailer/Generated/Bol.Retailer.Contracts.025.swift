public import Bol_Retailer_Types
public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_Form
import GS1_General_Specifications_Standard_JSON
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BolRetailerContracts.API.Retailer.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Offers: Offers.Interface, Sendable {
        public protocol Interface {
            func get(
                ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>,
                _ query: BolRetailerContracts.API.Retailer.Products.Offers.Request.GetQuery
            ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.CompetingOffersResponse
        }
    }
}

extension BolRetailerContracts.API.Retailer.Products.Offers: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Products.Offers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/products"
        HTTP.Segment.form(Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>.self)
        "offers"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Products.Offers.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Retailer.Products.Offers {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Products.Offers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int32?
        @Named("country-code")
        public var countryCode: BolRetailerContracts.API.Retailer.Products.Offers.Request.GetQuery.CountryCode?
        @Named("best-offer-only")
        public var bestOfferOnly: Bool?
        public var condition: BolRetailerContracts.API.Retailer.Products.Offers.Request.GetQuery.Condition?
        @Named("include-refurbished-conditions")
        public var includeRefurbishedConditions: Bool?

        public init(
            page: Int32? = nil,
            countryCode: BolRetailerContracts.API.Retailer.Products.Offers.Request.GetQuery.CountryCode? = nil,
            bestOfferOnly: Bool? = nil,
            condition: BolRetailerContracts.API.Retailer.Products.Offers.Request.GetQuery.Condition? = nil,
            includeRefurbishedConditions: Bool? = nil
        ) {
            self.page = page
            self.countryCode = countryCode
            self.bestOfferOnly = bestOfferOnly
            self.condition = condition
            self.includeRefurbishedConditions = includeRefurbishedConditions
        }
    }
}

extension BolRetailerContracts.API.Retailer.Products.Offers.Request.GetQuery.CountryCode {
    public var description: String { rawValue }
}

extension BolRetailerContracts.API.Retailer.Products.Offers.Request.GetQuery.Condition {
    public var description: String { rawValue }
}

extension BolRetailerContracts.API.Retailer.Products.Offers.Request.GetQuery {
    public enum CountryCode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nl = "NL"
        case be = "BE"
    }
}

extension BolRetailerContracts.API.Retailer.Products.Offers.Request.GetQuery {
    public enum Condition: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all = "ALL"
        case bad = "BAD"
        case moderate = "MODERATE"
        case reasonable = "REASONABLE"
        case good = "GOOD"
        case asNew = "AS_NEW"
        case new = "NEW"
        case refurbishedA = "REFURBISHED_A"
        case refurbishedB = "REFURBISHED_B"
        case refurbishedC = "REFURBISHED_C"
    }
}
