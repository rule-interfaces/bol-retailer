public import Bol_Retailer_Types
import Coder_Macros
public import Form
public import Form_Macros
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
    public struct Categories: Categories.Interface, Sendable {
        public protocol Interface {
            func get(_ headers: BolRetailerContracts.API.Retailer.Products.Categories.Request.GetHeaders) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProductCategoriesResponse
        }
    }
}

extension BolRetailerContracts.API.Retailer.Products.Categories: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Products.Categories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/products/categories"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Header.record(BolRetailerContracts.API.Retailer.Products.Categories.Request.GetHeaders.self)
    }
}

extension BolRetailerContracts.API.Retailer.Products.Categories {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Products.Categories.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acceptLanguage: String?

        public init(acceptLanguage: String? = nil) {
            self.acceptLanguage = acceptLanguage
        }
    }
}

extension BolRetailerContracts.API.Retailer.Products.Categories.Request.GetHeaders {
    public static var names: [String] { ["Accept-Language"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(acceptLanguage: values.acceptLanguage)
    }

    public var values: Values { .init(acceptLanguage: acceptLanguage) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BolRetailerContracts.API.Retailer.Products.Categories.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Language")
        public var acceptLanguage: String?

        public init(acceptLanguage: String? = nil) {
            self.acceptLanguage = acceptLanguage
        }
    }
}
