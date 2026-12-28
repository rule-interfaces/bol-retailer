public import Bol_Retailer_Types
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolRetailerContracts.API.Retailer.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancellation: Cancellation.Interface, Sendable {
        public protocol Interface {
            func cancel(_ request: BolRetailerContracts.API.Retailer.Orders.Cancellation.Request.Cancel) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus
        }
    }
}

extension BolRetailerContracts.API.Retailer.Orders.Cancellation: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Orders.Cancellation.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "retailer/orders/cancellation"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Orders.Cancellation.Request.Cancel.self, type: "application", subtype: "vnd.retailer.v10+json")
    }
}

extension BolRetailerContracts.API.Retailer.Orders.Cancellation {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Orders.Cancellation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        @Named("orderItems")
        public var orderItems: [Bol.Retailer.OrderItemCancellation]

        public init(orderItems: [Bol.Retailer.OrderItemCancellation]) {
            self.orderItems = orderItems
        }
    }
}
