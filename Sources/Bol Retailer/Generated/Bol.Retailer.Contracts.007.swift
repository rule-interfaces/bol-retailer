public import Bol_Retailer_Types
public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_Form
import GS1_General_Specifications_Standard_JSON
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolRetailerContracts.API.Retailer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Commission: Commission.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BolRetailerContracts.API.Retailer.Commission.Request.Create) async throws(Bol.Retailer.Failure) -> Bol.Retailer.BulkCommissionResponse
            func get(
                ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>,
                _ query: BolRetailerContracts.API.Retailer.Commission.Request.GetQuery
            ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.Commission
        }
    }
}

extension BolRetailerContracts.API.Retailer.Commission: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Commission.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/commission"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Commission.Request.Create.self, type: "application", subtype: "vnd.retailer.v10+json")
    }
}

extension BolRetailerContracts.API.Retailer.Commission.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/commission"
        HTTP.Segment.form(Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>.self)
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Commission.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Retailer.Commission {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Commission.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("commissionQueries")
        public var commissionQueries: [Bol.Retailer.BulkCommissionQuery]

        public init(commissionQueries: [Bol.Retailer.BulkCommissionQuery]) {
            self.commissionQueries = commissionQueries
        }
    }
}

extension BolRetailerContracts.API.Retailer.Commission.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("unit-price")
        public var unitPrice: Double
        public var condition: BolRetailerContracts.API.Retailer.Commission.Request.GetQuery.Condition?

        public init(unitPrice: Double, condition: BolRetailerContracts.API.Retailer.Commission.Request.GetQuery.Condition? = nil) {
            self.unitPrice = unitPrice
            self.condition = condition
        }
    }
}

extension BolRetailerContracts.API.Retailer.Commission.Request.GetQuery.Condition {
    public var description: String { rawValue }
}

extension BolRetailerContracts.API.Retailer.Commission.Request.GetQuery {
    public enum Condition: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new = "NEW"
        case asNew = "AS_NEW"
        case good = "GOOD"
        case reasonable = "REASONABLE"
        case moderate = "MODERATE"
    }
}
