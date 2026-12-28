public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BolRetailerContracts.API.Retailer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            var catalogProducts: BolRetailerContracts.API.Retailer.Content.CatalogProducts { get }
            var chunkRecommendations: BolRetailerContracts.API.Retailer.Content.ChunkRecommendations { get }
            var products: BolRetailerContracts.API.Retailer.Content.Products { get }
            var uploadReport: BolRetailerContracts.API.Retailer.Content.UploadReport { get }
        }
    }
}

extension BolRetailerContracts.API.Retailer.Content: HTTP.Interface {}
