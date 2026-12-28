public import Bol_Retailer_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension BolRetailerContracts.API.Retailer.Shipments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoices: Invoices.Interface, Sendable {
        public protocol Interface {
            var requests: BolRetailerContracts.API.Retailer.Shipments.Invoices.Requests { get }
            func upload(shipmentId: String, _ request: BolRetailerContracts.API.Retailer.Shipments.Invoices.Request.Upload) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus
        }
    }
}

extension BolRetailerContracts.API.Retailer.Shipments.Invoices: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Shipments.Invoices.Upload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/shipments/invoices"
        \.shipmentId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.multipart(BolRetailerContracts.API.Retailer.Shipments.Invoices.Request.Upload.self)
    }
}

extension BolRetailerContracts.API.Retailer.Shipments.Invoices {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Shipments.Invoices.Request {
    public struct Upload: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var invoice: HTTP.Body.Multipart.File

        public init(invoice: HTTP.Body.Multipart.File) {
            self.invoice = invoice
        }
    }
}

extension BolRetailerContracts.API.Retailer.Shipments.Invoices.Request.Upload {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let invoice = files["invoice"]?.first else { return nil }
        self.init(invoice: invoice)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["invoice"] = [invoice]
        return parts
    }
}

extension BolRetailerContracts.API.Retailer.Shipments.Invoices.Request.Upload {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}
