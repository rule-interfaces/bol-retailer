public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BolRetailerContracts.API.Retailer.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Performance: Performance.Interface, Sendable {
        public protocol Interface {
            var indicator: BolRetailerContracts.API.Retailer.Insights.Performance.Indicator { get }
        }
    }
}

extension BolRetailerContracts.API.Retailer.Insights.Performance: HTTP.Interface {}
