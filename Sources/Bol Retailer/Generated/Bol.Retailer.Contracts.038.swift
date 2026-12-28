public import Bol_Retailer_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BolRetailerContracts.API.Retailer.Retailers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ratings: Ratings.Interface, Sendable {
        public protocol Interface {
            func get(retailerId: String) async throws(Bol.Retailer.Failure) -> Bol.Retailer.BetaRetailerRating
        }
    }
}

extension BolRetailerContracts.API.Retailer.Retailers.Ratings: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Retailers.Ratings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/retailers"
        \.retailerId
        "ratings"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v11+json"))
    }
}
