public import Bol_Retailer_Types
public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension BolRetailerContracts.API.Retailer.Replenishments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LoadCarrierLabels: LoadCarrierLabels.Interface, Sendable {
        public protocol Interface {
            func get(replenishmentId: String, _ query: BolRetailerContracts.API.Retailer.Replenishments.LoadCarrierLabels.Request.GetQuery) async throws(Bol.Retailer.Failure) -> [Byte]
        }
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.LoadCarrierLabels: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Replenishments.LoadCarrierLabels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("retailer/replenishments/product-destinations/{}")
        "retailer/replenishments"
        \.replenishmentId
        "load-carrier-labels"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+pdf"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Replenishments.LoadCarrierLabels.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bol.Retailer.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.retailer.v10+pdf"), or: Bol.Retailer.Failure.refusal)
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.LoadCarrierLabels {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Replenishments.LoadCarrierLabels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("label-type")
        public var labelType: String?

        public init(labelType: String? = nil) {
            self.labelType = labelType
        }
    }
}
