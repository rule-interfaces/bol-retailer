public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Content {
    public struct Products: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Content {
    public var products: Bol.Retailer.Path.Retailer.Content.Products { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Content.Products {
    public func create(
        language: BolRetailerContracts.API.Retailer.Content.Products.Request.Create.Language,
        attributes: [Bol.Retailer.Attribute],
        assets: [Bol.Retailer.Asset]? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus {
        try await self.contract.retailer.content.products.create(BolRetailerContracts.API.Retailer.Content.Products.Request.Create(language: language, attributes: attributes, assets: assets))
    }
}
