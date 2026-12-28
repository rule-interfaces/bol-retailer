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

extension BolRetailerContracts.API.Retailer.ShippingLabels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeliveryOptions: DeliveryOptions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BolRetailerContracts.API.Retailer.ShippingLabels.DeliveryOptions.Request.Create) async throws(Bol.Retailer.Failure) -> Bol.Retailer.DeliveryOptionsResponse
        }
    }
}

extension BolRetailerContracts.API.Retailer.ShippingLabels.DeliveryOptions: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.ShippingLabels.DeliveryOptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/shipping-labels/delivery-options"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.ShippingLabels.DeliveryOptions.Request.Create.self, type: "application", subtype: "vnd.retailer.v10+json")
    }
}

extension BolRetailerContracts.API.Retailer.ShippingLabels.DeliveryOptions {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.ShippingLabels.DeliveryOptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("orderItems")
        public var orderItems: [Bol.Retailer.DeliveryOptionsRequestOrderItem]

        public init(orderItems: [Bol.Retailer.DeliveryOptionsRequestOrderItem]) {
            self.orderItems = orderItems
        }
    }
}
