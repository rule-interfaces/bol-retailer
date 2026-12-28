public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BolRetailerContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Shared: Shared.Interface, Sendable {
        public protocol Interface {
            var processStatus: BolRetailerContracts.API.Shared.ProcessStatus { get }
        }
    }
}

extension BolRetailerContracts.API.Shared: HTTP.Interface {}
