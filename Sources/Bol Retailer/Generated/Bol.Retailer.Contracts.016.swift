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

extension BolRetailerContracts.API.Retailer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Inventory: Inventory.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BolRetailerContracts.API.Retailer.Inventory.Request.GetQuery) async throws(Bol.Retailer.Failure) -> Bol.Retailer.InventoryResponse
        }
    }
}

extension BolRetailerContracts.API.Retailer.Inventory: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Inventory.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/inventory"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Inventory.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Retailer.Inventory {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Inventory.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int32?
        public var quantity: [String]?
        public var stock: String?
        public var state: String?
        public var query: String?

        public init(page: Int32? = nil, quantity: [String]? = nil, stock: String? = nil, state: String? = nil, query: String? = nil) {
            self.page = page
            self.quantity = quantity
            self.stock = stock
            self.state = state
            self.query = query
        }
    }
}
