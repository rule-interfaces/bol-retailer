public import Bol_Retailer_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BolRetailerContracts.API.Retailer.DeliveryPromise {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Profiles: Profiles.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProfilesResponse
        }
    }
}

extension BolRetailerContracts.API.Retailer.DeliveryPromise.Profiles: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.DeliveryPromise.Profiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/delivery-promise/profiles"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.delivery-promise.v1+json"))
    }
}
