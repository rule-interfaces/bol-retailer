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
public import JSON
public import JSON_Macros

extension BolRetailerContracts.API.Retailer.Offers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stock: Stock.Interface, Sendable {
        public protocol Interface {
            func replace(
                offerId: String,
                _ headers: BolRetailerContracts.API.Retailer.Offers.Stock.Request.ReplaceHeaders,
                _ request: BolRetailerContracts.API.Retailer.Offers.Stock.Request.Replace
            ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus
        }
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Stock: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Offers.Stock.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "retailer/offers"
        \.offerId
        "stock"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Header.record(BolRetailerContracts.API.Retailer.Offers.Stock.Request.ReplaceHeaders.self)
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Offers.Stock.Request.Replace.self, type: "application", subtype: "vnd.retailer.v10+json")
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Stock {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Offers.Stock.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xFulfilmentParty: String?

        public init(xFulfilmentParty: String? = nil) {
            self.xFulfilmentParty = xFulfilmentParty
        }
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Stock.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var amount: Int32?
        @Named("managedByRetailer")
        public var managedByRetailer: Bool?

        public init(amount: Int32? = nil, managedByRetailer: Bool? = nil) {
            self.amount = amount
            self.managedByRetailer = managedByRetailer
        }
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Stock.Request.ReplaceHeaders {
    public static var names: [String] { ["X-Fulfilment-Party"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xFulfilmentParty: values.xFulfilmentParty)
    }

    public var values: Values { .init(xFulfilmentParty: xFulfilmentParty) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BolRetailerContracts.API.Retailer.Offers.Stock.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Fulfilment-Party")
        public var xFulfilmentParty: String?

        public init(xFulfilmentParty: String? = nil) {
            self.xFulfilmentParty = xFulfilmentParty
        }
    }
}
