public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BolRetailerContracts.API.Retailer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeliveryPromise: DeliveryPromise.Interface, Sendable {
        public protocol Interface {
            var profiles: BolRetailerContracts.API.Retailer.DeliveryPromise.Profiles { get }
        }
    }
}

extension BolRetailerContracts.API.Retailer.DeliveryPromise: HTTP.Interface {}
