public import Bol_Retailer_Types
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolRetailerContracts.API.Retailer.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cleanup: Cleanup.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BolRetailerContracts.API.Retailer.Subscriptions.Cleanup.Request.Create) async throws(Bol.Retailer.Failure) -> JSON
        }
    }
}

extension BolRetailerContracts.API.Retailer.Subscriptions.Cleanup: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Subscriptions.Cleanup.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/subscriptions/cleanup"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.subscriptions.v11+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Subscriptions.Cleanup.Request.Create.self, type: "application", subtype: "vnd.subscriptions.v11+json")
    }
}

extension BolRetailerContracts.API.Retailer.Subscriptions.Cleanup {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Subscriptions.Cleanup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("removalTokens")
        public var removalTokens: [String]

        public init(removalTokens: [String]) {
            self.removalTokens = removalTokens
        }
    }
}
