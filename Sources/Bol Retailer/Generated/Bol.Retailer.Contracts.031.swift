public import Bol_Retailer_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BolRetailerContracts.API.Retailer.Replenishments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeliveryDates: DeliveryDates.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.DeliveryDatesResponse
        }
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.DeliveryDates: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Replenishments.DeliveryDates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/replenishments/delivery-dates"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
    }
}
