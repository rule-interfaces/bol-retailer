public import Bol_Retailer_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolRetailerContracts.API.Retailer.Content {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Products: Products.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BolRetailerContracts.API.Retailer.Content.Products.Request.Create) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus
        }
    }
}

extension BolRetailerContracts.API.Retailer.Content.Products: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Content.Products.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/content/products"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Content.Products.Request.Create.self, type: "application", subtype: "vnd.retailer.v10+json")
    }
}

extension BolRetailerContracts.API.Retailer.Content.Products {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Content.Products.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var language: BolRetailerContracts.API.Retailer.Content.Products.Request.Create.Language
        public var attributes: [Bol.Retailer.Attribute]
        public var assets: [Bol.Retailer.Asset]?

        public init(language: BolRetailerContracts.API.Retailer.Content.Products.Request.Create.Language, attributes: [Bol.Retailer.Attribute], assets: [Bol.Retailer.Asset]? = nil) {
            self.language = language
            self.attributes = attributes
            self.assets = assets
        }
    }
}

extension BolRetailerContracts.API.Retailer.Content.Products.Request.Create.Language {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "nl": .nl
            case "nl-BE": .nlBe
            case "fr": .fr
            case "fr-BE": .frBe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nl: "nl"
        case .nlBe: "nl-BE"
        case .fr: "fr"
        case .frBe: "fr-BE"
        case .other(let value): value
        }
    }
}

extension BolRetailerContracts.API.Retailer.Content.Products.Request.Create {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nl
        case nlBe
        case fr
        case frBe
        case other(String)
    }
}
