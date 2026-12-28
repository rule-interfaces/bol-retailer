public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Content {
    public struct CatalogProducts: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Content {
    public var catalogProducts: Bol.Retailer.Path.Retailer.Content.CatalogProducts { .init(contract: contract) }
}
