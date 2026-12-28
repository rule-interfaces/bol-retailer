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
    public struct SearchTerms: SearchTerms.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BolRetailerContracts.API.Retailer.Insights.SearchTerms.Request.GetQuery) async throws(Bol.Retailer.Failure) -> Bol.Retailer.SearchTerms
        }
    }
}

extension BolRetailerContracts.API.Retailer.Insights.SearchTerms: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Insights.SearchTerms.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/insights/search-terms"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Insights.SearchTerms.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Retailer.Insights.SearchTerms {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Insights.SearchTerms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("search-term")
        public var searchTerm: String
        public var period: BolRetailerContracts.API.Retailer.Insights.SearchTerms.Request.GetQuery.Period
        @Named("number-of-periods")
        public var numberOfPeriods: Int32
        @Named("related-search-terms")
        public var relatedSearchTerms: Bool?

        public init(searchTerm: String, period: BolRetailerContracts.API.Retailer.Insights.SearchTerms.Request.GetQuery.Period, numberOfPeriods: Int32, relatedSearchTerms: Bool? = nil) {
            self.searchTerm = searchTerm
            self.period = period
            self.numberOfPeriods = numberOfPeriods
            self.relatedSearchTerms = relatedSearchTerms
        }
    }
}

extension BolRetailerContracts.API.Retailer.Insights.SearchTerms.Request.GetQuery.Period {
    public var description: String { rawValue }
}

extension BolRetailerContracts.API.Retailer.Insights.SearchTerms.Request.GetQuery {
    public enum Period: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day = "DAY"
        case week = "WEEK"
        case month = "MONTH"
    }
}
