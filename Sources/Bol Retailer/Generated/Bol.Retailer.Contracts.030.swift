public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BolRetailerContracts.API.Retailer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Products: Products.Interface, Sendable {
        public protocol Interface {
            var categories: BolRetailerContracts.API.Retailer.Products.Categories { get }
            var list: BolRetailerContracts.API.Retailer.Products.List { get }
            var listFilters: BolRetailerContracts.API.Retailer.Products.ListFilters { get }
            var assets: BolRetailerContracts.API.Retailer.Products.Assets { get }
            var offers: BolRetailerContracts.API.Retailer.Products.Offers { get }
            var placement: BolRetailerContracts.API.Retailer.Products.Placement { get }
            var priceStarBoundaries: BolRetailerContracts.API.Retailer.Products.PriceStarBoundaries { get }
            var productIds: BolRetailerContracts.API.Retailer.Products.ProductIds { get }
            var ratings: BolRetailerContracts.API.Retailer.Products.Ratings { get }
        }
    }
}

extension BolRetailerContracts.API.Retailer.Products: HTTP.Interface {}
