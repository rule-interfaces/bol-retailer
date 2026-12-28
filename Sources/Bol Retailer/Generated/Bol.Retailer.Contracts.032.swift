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

extension BolRetailerContracts.API.Retailer.Replenishments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PickupTimeSlots: PickupTimeSlots.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BolRetailerContracts.API.Retailer.Replenishments.PickupTimeSlots.Request.Create) async throws(Bol.Retailer.Failure) -> Bol.Retailer.PickupTimeSlotsResponse
        }
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.PickupTimeSlots: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Replenishments.PickupTimeSlots.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/replenishments/pickup-time-slots"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Replenishments.PickupTimeSlots.Request.Create.self, type: "application", subtype: "vnd.retailer.v10+json")
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.PickupTimeSlots {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Replenishments.PickupTimeSlots.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var address: Bol.Retailer.PickupTimeSlotsAddress
        @Named("numberOfLoadCarriers")
        public var numberOfLoadCarriers: Int32

        public init(address: Bol.Retailer.PickupTimeSlotsAddress, numberOfLoadCarriers: Int32) {
            self.address = address
            self.numberOfLoadCarriers = numberOfLoadCarriers
        }
    }
}
