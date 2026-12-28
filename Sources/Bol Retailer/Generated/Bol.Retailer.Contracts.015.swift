public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BolRetailerContracts.API.Retailer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Insights: Insights.Interface, Sendable {
        public protocol Interface {
            var offer: BolRetailerContracts.API.Retailer.Insights.Offer { get }
            var performance: BolRetailerContracts.API.Retailer.Insights.Performance { get }
            var productRanks: BolRetailerContracts.API.Retailer.Insights.ProductRanks { get }
            var salesForecast: BolRetailerContracts.API.Retailer.Insights.SalesForecast { get }
            var searchTerms: BolRetailerContracts.API.Retailer.Insights.SearchTerms { get }
        }
    }
}

extension BolRetailerContracts.API.Retailer.Insights: HTTP.Interface {}
