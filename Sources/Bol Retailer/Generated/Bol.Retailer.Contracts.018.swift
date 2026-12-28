public import Bol_Retailer_Types
import Coder_Macros
public import Form
import Form_IETF_RFC_4648
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648

extension BolRetailerContracts.API.Retailer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoices: Invoices.Interface, Sendable {
        public protocol Interface {
            var specification: BolRetailerContracts.API.Retailer.Invoices.Specification { get }
            func get(_ query: BolRetailerContracts.API.Retailer.Invoices.Request.GetQuery) async throws(Bol.Retailer.Failure) -> IETF.RFC.`4648`.Base64.Bytes
            func get(invoiceId: String) async throws(Bol.Retailer.Failure) -> IETF.RFC.`4648`.Base64.Bytes
        }
    }
}

extension BolRetailerContracts.API.Retailer.Invoices: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Invoices.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/invoices"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Invoices.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Retailer.Invoices.GetInvoiceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/invoices"
        \.invoiceId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
    }
}

extension BolRetailerContracts.API.Retailer.Invoices {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("period-start-date")
        public var periodStartDate: String?
        @Named("period-end-date")
        public var periodEndDate: String?

        public init(periodStartDate: String? = nil, periodEndDate: String? = nil) {
            self.periodStartDate = periodStartDate
            self.periodEndDate = periodEndDate
        }
    }
}
