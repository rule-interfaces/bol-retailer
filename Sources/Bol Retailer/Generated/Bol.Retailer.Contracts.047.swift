public import Bol_Retailer_Types
public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolRetailerContracts.API.Retailer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ShippingLabels: ShippingLabels.Interface, Sendable {
        public protocol Interface {
            var deliveryOptions: BolRetailerContracts.API.Retailer.ShippingLabels.DeliveryOptions { get }
            func create(_ request: BolRetailerContracts.API.Retailer.ShippingLabels.Request.Create) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus
            func get(shippingLabelId: String) async throws(Bol.Retailer.Failure) -> HTTP.Reply.Message<BolRetailerContracts.API.Retailer.ShippingLabels.Reply.GetHeaders, [Byte]>
        }
    }
}

extension BolRetailerContracts.API.Retailer.ShippingLabels: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.ShippingLabels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/shipping-labels"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.ShippingLabels.Request.Create.self, type: "application", subtype: "vnd.retailer.v10+json")
    }
}

extension BolRetailerContracts.API.Retailer.ShippingLabels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/shipping-labels"
        \.shippingLabelId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+pdf"))
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, BolRetailerContracts.API.Retailer.ShippingLabels.Reply.GetHeaders>, HTTP.Reply.Octets>, Bol.Retailer.Failure.Refusal>
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(BolRetailerContracts.API.Retailer.ShippingLabels.Reply.GetHeaders.self), HTTP.Reply.Octets(type: "application", subtype: "vnd.retailer.v10+pdf")),
            or: Bol.Retailer.Failure.refusal
        )
    }
}

extension BolRetailerContracts.API.Retailer.ShippingLabels {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.ShippingLabels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("orderItems")
        public var orderItems: [Bol.Retailer.DeliveryOptionsRequestOrderItem]
        @Named("shippingLabelOfferId")
        public var shippingLabelOfferId: String

        public init(orderItems: [Bol.Retailer.DeliveryOptionsRequestOrderItem], shippingLabelOfferId: String) {
            self.orderItems = orderItems
            self.shippingLabelOfferId = shippingLabelOfferId
        }
    }
}

extension BolRetailerContracts.API.Retailer.ShippingLabels {
    public enum Reply {}
}

extension BolRetailerContracts.API.Retailer.ShippingLabels.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTrackAndTraceCode: String?
        public var xTransporterCode: String?

        public init(xTrackAndTraceCode: String? = nil, xTransporterCode: String? = nil) {
            self.xTrackAndTraceCode = xTrackAndTraceCode
            self.xTransporterCode = xTransporterCode
        }
    }
}

extension BolRetailerContracts.API.Retailer.ShippingLabels.Reply.GetHeaders {
    public static var names: [String] { ["X-Track-And-Trace-Code", "X-Transporter-Code"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTrackAndTraceCode: values.xTrackAndTraceCode, xTransporterCode: values.xTransporterCode)
    }

    public var values: Values { .init(xTrackAndTraceCode: xTrackAndTraceCode, xTransporterCode: xTransporterCode) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BolRetailerContracts.API.Retailer.ShippingLabels.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Track-And-Trace-Code")
        public var xTrackAndTraceCode: String?
        @Named("X-Transporter-Code")
        public var xTransporterCode: String?

        public init(xTrackAndTraceCode: String? = nil, xTransporterCode: String? = nil) {
            self.xTrackAndTraceCode = xTrackAndTraceCode
            self.xTransporterCode = xTransporterCode
        }
    }
}
