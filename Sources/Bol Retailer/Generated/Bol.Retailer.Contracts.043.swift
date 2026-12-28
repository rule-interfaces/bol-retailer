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

extension BolRetailerContracts.API.Retailer.Shipments.Invoices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Requests: Requests.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BolRetailerContracts.API.Retailer.Shipments.Invoices.Requests.Request.GetQuery) async throws(Bol.Retailer.Failure) -> Bol.Retailer.InvoiceRequestsResponse
        }
    }
}

extension BolRetailerContracts.API.Retailer.Shipments.Invoices.Requests: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Shipments.Invoices.Requests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/shipments/invoices/requests"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Shipments.Invoices.Requests.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Retailer.Shipments.Invoices.Requests {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Shipments.Invoices.Requests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("shipment-id")
        public var shipmentId: String?
        public var page: Int32?
        public var state: String?

        public init(shipmentId: String? = nil, page: Int32? = nil, state: String? = nil) {
            self.shipmentId = shipmentId
            self.page = page
            self.state = state
        }
    }
}
