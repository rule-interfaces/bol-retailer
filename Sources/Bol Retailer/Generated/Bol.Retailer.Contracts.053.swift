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

extension BolRetailerContracts.API.Retailer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transports: Transports.Interface, Sendable {
        public protocol Interface {
            func update(transportId: String, _ request: BolRetailerContracts.API.Retailer.Transports.Request.Update) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus
        }
    }
}

extension BolRetailerContracts.API.Retailer.Transports: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Transports.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "retailer/transports"
        \.transportId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Transports.Request.Update.self, type: "application", subtype: "vnd.retailer.v10+json")
    }
}

extension BolRetailerContracts.API.Retailer.Transports {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Transports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("transporterCode")
        public var transporterCode: String?
        @Named("trackAndTrace")
        public var trackAndTrace: String?

        public init(transporterCode: String? = nil, trackAndTrace: String? = nil) {
            self.transporterCode = transporterCode
            self.trackAndTrace = trackAndTrace
        }
    }
}
