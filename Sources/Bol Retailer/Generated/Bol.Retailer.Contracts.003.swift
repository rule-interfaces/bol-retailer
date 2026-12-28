public import Bol_Retailer_Types
public import Byte
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolRetailerContracts.API.Retailer.Offers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unpublished: Unpublished.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BolRetailerContracts.API.Retailer.Offers.Unpublished.Request.Create) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus
            func get(reportId: String) async throws(Bol.Retailer.Failure) -> [Byte]
        }
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Unpublished: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Offers.Unpublished.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/offers/unpublished"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Offers.Unpublished.Request.Create.self, type: "application", subtype: "vnd.retailer.v10+json")
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Unpublished.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/offers/unpublished"
        \.reportId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+csv"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bol.Retailer.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.retailer.v10+csv"), or: Bol.Retailer.Failure.refusal)
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Unpublished {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Offers.Unpublished.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let format: BolRetailerContracts.API.Retailer.Offers.Unpublished.Request.Create.Format

        public init() {
            self.format = .csv
        }

        private init(format: BolRetailerContracts.API.Retailer.Offers.Unpublished.Request.Create.Format) {
            self.format = format
        }
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Unpublished.Request.Create.Format {
    public var description: String { rawValue }
}

extension BolRetailerContracts.API.Retailer.Offers.Unpublished.Request.Create {
    public enum Format: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case csv = "CSV"
    }
}
