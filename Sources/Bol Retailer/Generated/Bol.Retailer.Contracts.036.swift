public import Bol_Retailer_Types
public import Byte
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension BolRetailerContracts.API.Retailer.Replenishments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PickList: PickList.Interface, Sendable {
        public protocol Interface {
            func get(replenishmentId: String) async throws(Bol.Retailer.Failure) -> [Byte]
        }
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.PickList: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Replenishments.PickList.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("retailer/replenishments/product-destinations/{}")
        "retailer/replenishments"
        \.replenishmentId
        "pick-list"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+pdf"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bol.Retailer.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.retailer.v10+pdf"), or: Bol.Retailer.Failure.refusal)
    }
}
