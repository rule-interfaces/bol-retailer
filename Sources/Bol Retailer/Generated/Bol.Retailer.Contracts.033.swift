public import Bol_Retailer_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolRetailerContracts.API.Retailer.Replenishments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProductDestinations: ProductDestinations.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BolRetailerContracts.API.Retailer.Replenishments.ProductDestinations.Request.Create) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus
            func get(productDestinationsId: String) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProductDestinationsResponse
        }
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.ProductDestinations: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Replenishments.ProductDestinations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/replenishments/product-destinations"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Replenishments.ProductDestinations.Request.Create.self, type: "application", subtype: "vnd.retailer.v10+json")
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.ProductDestinations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/replenishments/product-destinations"
        \.productDestinationsId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.ProductDestinations {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Replenishments.ProductDestinations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var eans: [Bol.Retailer.Ean]

        public init(eans: [Bol.Retailer.Ean]) {
            self.eans = eans
        }
    }
}
