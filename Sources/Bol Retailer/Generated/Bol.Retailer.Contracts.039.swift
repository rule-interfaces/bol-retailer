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
    public struct PerformanceStatus: PerformanceStatus.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.PerformanceStatus
        }
    }
}

extension BolRetailerContracts.API.Retailer.Retailers.PerformanceStatus: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Retailers.PerformanceStatus.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/retailers/performance-status"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v11+json"))
    }
}
