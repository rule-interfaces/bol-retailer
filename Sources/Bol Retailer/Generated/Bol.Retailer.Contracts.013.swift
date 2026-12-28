public import Bol_Retailer_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BolRetailerContracts.API.Retailer.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SalesForecast: SalesForecast.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BolRetailerContracts.API.Retailer.Insights.SalesForecast.Request.GetQuery) async throws(Bol.Retailer.Failure) -> Bol.Retailer.SalesForecastResponse
        }
    }
}

extension BolRetailerContracts.API.Retailer.Insights.SalesForecast: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Insights.SalesForecast.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/insights/sales-forecast"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Insights.SalesForecast.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Retailer.Insights.SalesForecast {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Insights.SalesForecast.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("offer-id")
        public var offerId: String
        @Named("weeks-ahead")
        public var weeksAhead: Int32

        public init(offerId: String, weeksAhead: Int32) {
            self.offerId = offerId
            self.weeksAhead = weeksAhead
        }
    }
}
