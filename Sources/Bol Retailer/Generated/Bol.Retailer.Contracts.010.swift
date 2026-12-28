public import Bol_Retailer_Types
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

extension BolRetailerContracts.API.Retailer.Insights.Performance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Indicator: Indicator.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BolRetailerContracts.API.Retailer.Insights.Performance.Indicator.Request.GetQuery) async throws(Bol.Retailer.Failure) -> Bol.Retailer.PerformanceIndicators
        }
    }
}

extension BolRetailerContracts.API.Retailer.Insights.Performance.Indicator: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Insights.Performance.Indicator.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/insights/performance/indicator"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Insights.Performance.Indicator.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Retailer.Insights.Performance.Indicator {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Insights.Performance.Indicator.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: BolRetailerContracts.API.Retailer.Insights.Performance.Indicator.Request.GetQuery.Name
        public var year: String
        public var week: String

        public init(name: BolRetailerContracts.API.Retailer.Insights.Performance.Indicator.Request.GetQuery.Name, year: String, week: String) {
            self.name = name
            self.year = year
            self.week = week
        }
    }
}

extension BolRetailerContracts.API.Retailer.Insights.Performance.Indicator.Request.GetQuery.Name {
    public var description: String { rawValue }
}

extension BolRetailerContracts.API.Retailer.Insights.Performance.Indicator.Request.GetQuery {
    public enum Name: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cancellations = "CANCELLATIONS"
        case fulfilment = "FULFILMENT"
        case phoneAvailability = "PHONE_AVAILABILITY"
        case responseTime = "RESPONSE_TIME"
        case caseItemRatio = "CASE_ITEM_RATIO"
        case trackAndTrace = "TRACK_AND_TRACE"
        case returns = "RETURNS"
        case reviews = "REVIEWS"
    }
}
