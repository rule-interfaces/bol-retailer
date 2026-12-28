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

extension BolRetailerContracts.API.Retailer.Promotions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Products: Products.Interface, Sendable {
        public protocol Interface {
            func get(promotionId: String, _ query: BolRetailerContracts.API.Retailer.Promotions.Products.Request.GetQuery) async throws(Bol.Retailer.Failure) -> Bol.Retailer.Products
        }
    }
}

extension BolRetailerContracts.API.Retailer.Promotions.Products: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Promotions.Products.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/promotions"
        \.promotionId
        "products"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Promotions.Products.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Retailer.Promotions.Products {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Promotions.Products.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int32?

        public init(page: Int32? = nil) {
            self.page = page
        }
    }
}
