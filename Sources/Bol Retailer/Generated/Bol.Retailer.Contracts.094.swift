public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Products {
    public struct ListFilters: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Products {
    public var listFilters: Bol.Retailer.Path.Retailer.Products.ListFilters { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Products.ListFilters {
    public func get(
        _ query: BolRetailerContracts.API.Retailer.Products.ListFilters.Request.GetQuery,
        _ headers: BolRetailerContracts.API.Retailer.Products.ListFilters.Request.GetHeaders
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProductListFiltersResponse {
        try await self.contract.retailer.products.listFilters.get(query, headers)
    }
}
