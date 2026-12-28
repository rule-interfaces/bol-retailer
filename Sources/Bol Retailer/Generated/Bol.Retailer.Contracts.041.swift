public import Bol_Retailer_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BolRetailerContracts.API.Retailer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Retailers: Retailers.Interface, Sendable {
        public protocol Interface {
            var ratings: BolRetailerContracts.API.Retailer.Retailers.Ratings { get }
            var performanceStatus: BolRetailerContracts.API.Retailer.Retailers.PerformanceStatus { get }
            var kpiScores: BolRetailerContracts.API.Retailer.Retailers.KpiScores { get }
            func get(retailerId: String) async throws(Bol.Retailer.Failure) -> Bol.Retailer.RetailerInformationResponse
        }
    }
}

extension BolRetailerContracts.API.Retailer.Retailers: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Retailers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("retailer/retailers/kpi-scores", "retailer/retailers/performance-status")
        "retailer/retailers"
        \.retailerId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
    }
}
