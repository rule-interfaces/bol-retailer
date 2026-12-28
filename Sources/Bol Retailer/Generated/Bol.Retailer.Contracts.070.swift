public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BolRetailerContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var retailer: BolRetailerContracts.API.Retailer { get }
            var shared: BolRetailerContracts.API.Shared { get }
        }
    }
}

extension BolRetailerContracts.API: HTTP.Interface {}
