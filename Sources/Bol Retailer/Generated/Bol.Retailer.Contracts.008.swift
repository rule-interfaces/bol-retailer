public import Bol_Retailer_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolRetailerContracts.API.Retailer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Commissions: Commissions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BolRetailerContracts.API.Retailer.Commissions.Request.Create) async throws(Bol.Retailer.Failure) -> Bol.Retailer.BulkCommissionRatesMultiStatusResponse
        }
    }
}

extension BolRetailerContracts.API.Retailer.Commissions: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Commissions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/commissions"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Commissions.Request.Create.self, type: "application", subtype: "vnd.retailer.v10+json")
    }
}

extension BolRetailerContracts.API.Retailer.Commissions {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Commissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var products: [Bol.Retailer.Ean]

        public init(products: [Bol.Retailer.Ean]) {
            self.products = products
        }
    }
}
