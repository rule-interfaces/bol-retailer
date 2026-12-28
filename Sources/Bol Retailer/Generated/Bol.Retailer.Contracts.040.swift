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

extension BolRetailerContracts.API.Retailer.Retailers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct KpiScores: KpiScores.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BolRetailerContracts.API.Retailer.Retailers.KpiScores.Request.GetQuery) async throws(Bol.Retailer.Failure) -> Bol.Retailer.KpiScore
        }
    }
}

extension BolRetailerContracts.API.Retailer.Retailers.KpiScores: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Retailers.KpiScores.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/retailers/kpi-scores"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v11+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Retailers.KpiScores.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Retailer.Retailers.KpiScores {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Retailers.KpiScores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var kpi: BolRetailerContracts.API.Retailer.Retailers.KpiScores.Request.GetQuery.Kpi
        public var week: String

        public init(kpi: BolRetailerContracts.API.Retailer.Retailers.KpiScores.Request.GetQuery.Kpi, week: String) {
            self.kpi = kpi
            self.week = week
        }
    }
}

extension BolRetailerContracts.API.Retailer.Retailers.KpiScores.Request.GetQuery.Kpi {
    public var description: String { rawValue }
}

extension BolRetailerContracts.API.Retailer.Retailers.KpiScores.Request.GetQuery {
    public enum Kpi: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cancellations = "CANCELLATIONS"
        case caseItemRatio = "CASE_ITEM_RATIO"
        case fulfilment = "FULFILMENT"
        case handover = "HANDOVER"
        case onTime = "ON_TIME"
        case responseTime = "RESPONSE_TIME"
        case returns = "RETURNS"
        case reviews = "REVIEWS"
        case trackAndTrace = "TRACK_AND_TRACE"
    }
}
