public import Bol_Retailer_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BolRetailerContracts.API.Retailer.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Test: Test.Interface, Sendable {
        public protocol Interface {
            func test(subscriptionId: String) async throws(Bol.Retailer.Failure) -> Bol.Retailer.TestNotificationResponse
        }
    }
}

extension BolRetailerContracts.API.Retailer.Subscriptions.Test: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Subscriptions.Test.Test: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/subscriptions/test"
        \.subscriptionId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.subscriptions.v11+json"))
    }
}
