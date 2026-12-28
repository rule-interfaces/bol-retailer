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

extension BolRetailerContracts.API.Retailer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            var cancellation: BolRetailerContracts.API.Retailer.Orders.Cancellation { get }
            func get(_ query: BolRetailerContracts.API.Retailer.Orders.Request.GetQuery) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ReducedOrders
            func get(orderId: String) async throws(Bol.Retailer.Failure) -> Bol.Retailer.Order
        }
    }
}

extension BolRetailerContracts.API.Retailer.Orders: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Orders.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/orders"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Orders.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Retailer.Orders.GetOrderId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/orders"
        \.orderId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
    }
}

extension BolRetailerContracts.API.Retailer.Orders {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int32?
        @Named("fulfilment-method")
        public var fulfilmentMethod: BolRetailerContracts.API.Retailer.Orders.Request.GetQuery.FulfilmentMethod?
        public var status: BolRetailerContracts.API.Retailer.Orders.Request.GetQuery.Status?
        @Named("change-interval-minute")
        public var changeIntervalMinute: Int32?
        @Named("latest-change-date")
        public var latestChangeDate: String?
        @Named("vvb-only")
        public var vvbOnly: Bool?

        public init(
            page: Int32? = nil,
            fulfilmentMethod: BolRetailerContracts.API.Retailer.Orders.Request.GetQuery.FulfilmentMethod? = nil,
            status: BolRetailerContracts.API.Retailer.Orders.Request.GetQuery.Status? = nil,
            changeIntervalMinute: Int32? = nil,
            latestChangeDate: String? = nil,
            vvbOnly: Bool? = nil
        ) {
            self.page = page
            self.fulfilmentMethod = fulfilmentMethod
            self.status = status
            self.changeIntervalMinute = changeIntervalMinute
            self.latestChangeDate = latestChangeDate
            self.vvbOnly = vvbOnly
        }
    }
}

extension BolRetailerContracts.API.Retailer.Orders.Request.GetQuery.FulfilmentMethod {
    public var description: String { rawValue }
}

extension BolRetailerContracts.API.Retailer.Orders.Request.GetQuery.Status {
    public var description: String { rawValue }
}

extension BolRetailerContracts.API.Retailer.Orders.Request.GetQuery {
    public enum FulfilmentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fbr = "FBR"
        case fbb = "FBB"
        case all = "ALL"
    }
}

extension BolRetailerContracts.API.Retailer.Orders.Request.GetQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open = "OPEN"
        case shipped = "SHIPPED"
        case all = "ALL"
    }
}
