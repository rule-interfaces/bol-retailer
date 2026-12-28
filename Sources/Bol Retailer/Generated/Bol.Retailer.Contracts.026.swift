public import Bol_Retailer_Types
public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_Form
import GS1_General_Specifications_Standard_JSON
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BolRetailerContracts.API.Retailer.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Placement: Placement.Interface, Sendable {
        public protocol Interface {
            func get(
                ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>,
                _ query: BolRetailerContracts.API.Retailer.Products.Placement.Request.GetQuery,
                _ headers: BolRetailerContracts.API.Retailer.Products.Placement.Request.GetHeaders
            ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProductPlacementResponse
        }
    }
}

extension BolRetailerContracts.API.Retailer.Products.Placement: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Products.Placement.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/products"
        HTTP.Segment.form(Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>.self)
        "placement"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Products.Placement.Request.GetQuery.self)
        HTTP.Header.record(BolRetailerContracts.API.Retailer.Products.Placement.Request.GetHeaders.self)
    }
}

extension BolRetailerContracts.API.Retailer.Products.Placement {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Products.Placement.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("country-code")
        public var countryCode: BolRetailerContracts.API.Retailer.Products.Placement.Request.GetQuery.CountryCode?

        public init(countryCode: BolRetailerContracts.API.Retailer.Products.Placement.Request.GetQuery.CountryCode? = nil) {
            self.countryCode = countryCode
        }
    }
}

extension BolRetailerContracts.API.Retailer.Products.Placement.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acceptLanguage: BolRetailerContracts.API.Retailer.Products.Placement.Request.GetHeaders.Values.AcceptLanguage?

        public init(acceptLanguage: BolRetailerContracts.API.Retailer.Products.Placement.Request.GetHeaders.Values.AcceptLanguage? = nil) {
            self.acceptLanguage = acceptLanguage
        }
    }
}

extension BolRetailerContracts.API.Retailer.Products.Placement.Request.GetQuery.CountryCode {
    public var description: String { rawValue }
}

extension BolRetailerContracts.API.Retailer.Products.Placement.Request.GetQuery {
    public enum CountryCode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nl = "NL"
        case be = "BE"
    }
}

extension BolRetailerContracts.API.Retailer.Products.Placement.Request.GetHeaders.Values.AcceptLanguage {
    public var description: String { rawValue }
}

extension BolRetailerContracts.API.Retailer.Products.Placement.Request.GetHeaders.Values {
    public enum AcceptLanguage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nl
        case nlBe = "nl-BE"
        case frBe = "fr-BE"
    }
}

extension BolRetailerContracts.API.Retailer.Products.Placement.Request.GetHeaders {
    public static var names: [String] { ["Accept-Language"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(acceptLanguage: values.acceptLanguage)
    }

    public var values: Values { .init(acceptLanguage: acceptLanguage) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BolRetailerContracts.API.Retailer.Products.Placement.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Language")
        public var acceptLanguage: BolRetailerContracts.API.Retailer.Products.Placement.Request.GetHeaders.Values.AcceptLanguage?

        public init(acceptLanguage: BolRetailerContracts.API.Retailer.Products.Placement.Request.GetHeaders.Values.AcceptLanguage? = nil) {
            self.acceptLanguage = acceptLanguage
        }
    }
}
