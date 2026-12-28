public import Bol_Retailer_Types
public import Byte
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON

extension BolRetailerContracts.API.Retailer.Invoices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Specification: Specification.Interface, Sendable {
        public protocol Interface {
            func get(invoiceId: String, _ query: BolRetailerContracts.API.Retailer.Invoices.Specification.Request.GetQuery) async throws(Bol.Retailer.Failure) -> JSON
            func spreadsheet(invoiceId: String, _ query: BolRetailerContracts.API.Retailer.Invoices.Specification.Request.SpreadsheetQuery) async throws(Bol.Retailer.Failure) -> [Byte]
        }
    }
}

extension BolRetailerContracts.API.Retailer.Invoices.Specification: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Invoices.Specification.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/invoices"
        \.invoiceId
        "specification"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Invoices.Specification.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Retailer.Invoices.Specification.Spreadsheet: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/invoices"
        \.invoiceId
        "specification"
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Accept"), .init(unchecked: "application/vnd.retailer.v10+openxmlformats-officedocument.spreadsheetml.sheet"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Invoices.Specification.Request.SpreadsheetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bol.Retailer.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Bol.Retailer.Failure.refusal)
    }
}

extension BolRetailerContracts.API.Retailer.Invoices.Specification {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Invoices.Specification.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int32?

        public init(page: Int32? = nil) {
            self.page = page
        }
    }
}

extension BolRetailerContracts.API.Retailer.Invoices.Specification.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SpreadsheetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int32?

        public init(page: Int32? = nil) {
            self.page = page
        }
    }
}
