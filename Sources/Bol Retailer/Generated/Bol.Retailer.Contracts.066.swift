public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BolRetailerContracts.API.Retailer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WhiteSpots: WhiteSpots.Interface, Sendable {
        public protocol Interface {
            var export: BolRetailerContracts.API.Retailer.WhiteSpots.Export { get }
        }
    }
}

extension BolRetailerContracts.API.Retailer.WhiteSpots: HTTP.Interface {}
