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
    public struct Offer: Offer.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BolRetailerContracts.API.Retailer.Insights.Offer.Request.GetQuery) async throws(Bol.Retailer.Failure) -> Bol.Retailer.OfferInsights
        }
    }
}

extension BolRetailerContracts.API.Retailer.Insights.Offer: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Insights.Offer.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/insights/offer"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Insights.Offer.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Retailer.Insights.Offer {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Insights.Offer.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("offer-id")
        public var offerId: String
        public var period: BolRetailerContracts.API.Retailer.Insights.Offer.Request.GetQuery.Period
        @Named("number-of-periods")
        public var numberOfPeriods: Int32
        public var name: BolRetailerContracts.API.Retailer.Insights.Offer.Request.GetQuery.Name

        public init(
            offerId: String,
            period: BolRetailerContracts.API.Retailer.Insights.Offer.Request.GetQuery.Period,
            numberOfPeriods: Int32,
            name: BolRetailerContracts.API.Retailer.Insights.Offer.Request.GetQuery.Name
        ) {
            self.offerId = offerId
            self.period = period
            self.numberOfPeriods = numberOfPeriods
            self.name = name
        }
    }
}

extension BolRetailerContracts.API.Retailer.Insights.Offer.Request.GetQuery.Period {
    public var description: String { rawValue }
}

extension BolRetailerContracts.API.Retailer.Insights.Offer.Request.GetQuery.Name {
    public var description: String { rawValue }
}

extension BolRetailerContracts.API.Retailer.Insights.Offer.Request.GetQuery {
    public enum Period: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day = "DAY"
        case week = "WEEK"
        case month = "MONTH"
    }
}

extension BolRetailerContracts.API.Retailer.Insights.Offer.Request.GetQuery {
    public enum Name: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case productVisits = "PRODUCT_VISITS"
        case buyBoxPercentage = "BUY_BOX_PERCENTAGE"
    }
}
