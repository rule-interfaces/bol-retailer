public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Products {
    public struct Categories: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Products {
    public var categories: Bol.Retailer.Path.Retailer.Products.Categories { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Products.Categories {
    public func get(acceptLanguage: String? = nil) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProductCategoriesResponse {
        try await self.contract.retailer.products.categories.get(BolRetailerContracts.API.Retailer.Products.Categories.Request.GetHeaders(acceptLanguage: acceptLanguage))
    }
}
