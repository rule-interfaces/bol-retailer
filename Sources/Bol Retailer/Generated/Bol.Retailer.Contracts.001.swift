public import Bol_Retailer_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BolRetailerContracts.API.Retailer.Offers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotForSaleReasons: NotForSaleReasons.Interface, Sendable {
        public protocol Interface {
            func get(offerId: String) async throws(Bol.Retailer.Failure) -> Bol.Retailer.NotForSaleReasons
        }
    }
}

extension BolRetailerContracts.API.Retailer.Offers.NotForSaleReasons: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Offers.NotForSaleReasons.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("retailer/offers/export/{}", "retailer/offers/unpublished/{}")
        "retailer/offers"
        \.offerId
        "not-for-sale-reasons"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v11+json"))
    }
}
