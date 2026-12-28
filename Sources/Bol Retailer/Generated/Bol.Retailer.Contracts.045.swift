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
public import JSON
public import JSON_Macros

extension BolRetailerContracts.API.Retailer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Shipments: Shipments.Interface, Sendable {
        public protocol Interface {
            var invoices: BolRetailerContracts.API.Retailer.Shipments.Invoices { get }
            func get(_ query: BolRetailerContracts.API.Retailer.Shipments.Request.GetQuery) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ShipmentsResponse
            func create(_ request: BolRetailerContracts.API.Retailer.Shipments.Request.Create) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus
            func get(shipmentId: String) async throws(Bol.Retailer.Failure) -> Bol.Retailer.Shipment
        }
    }
}

extension BolRetailerContracts.API.Retailer.Shipments: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Shipments.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/shipments"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Shipments.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Retailer.Shipments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/shipments"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Shipments.Request.Create.self, type: "application", subtype: "vnd.retailer.v10+json")
    }
}

extension BolRetailerContracts.API.Retailer.Shipments.GetShipmentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/shipments"
        \.shipmentId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
    }
}

extension BolRetailerContracts.API.Retailer.Shipments {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Shipments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int32?
        @Named("fulfilment-method")
        public var fulfilmentMethod: String?
        @Named("order-id")
        public var orderId: String?

        public init(page: Int32? = nil, fulfilmentMethod: String? = nil, orderId: String? = nil) {
            self.page = page
            self.fulfilmentMethod = fulfilmentMethod
            self.orderId = orderId
        }
    }
}

extension BolRetailerContracts.API.Retailer.Shipments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("orderItems")
        public var orderItems: [Bol.Retailer.OrderItem]
        @Named("shipmentReference")
        public var shipmentReference: String?
        @Named("shippingLabelId")
        public var shippingLabelId: String?
        public var transport: BolRetailerContracts.API.Retailer.Shipments.Request.Create.Transport?

        public init(
            orderItems: [Bol.Retailer.OrderItem],
            shipmentReference: String? = nil,
            shippingLabelId: String? = nil,
            transport: BolRetailerContracts.API.Retailer.Shipments.Request.Create.Transport? = nil
        ) {
            self.orderItems = orderItems
            self.shipmentReference = shipmentReference
            self.shippingLabelId = shippingLabelId
            self.transport = transport
        }
    }
}

extension BolRetailerContracts.API.Retailer.Shipments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transport: Hashable, Sendable, JSON.Coded {
        @Named("transporterCode")
        public var transporterCode: String
        @Named("trackAndTrace")
        public var trackAndTrace: String?

        public init(transporterCode: String, trackAndTrace: String? = nil) {
            self.transporterCode = transporterCode
            self.trackAndTrace = trackAndTrace
        }
    }
}
