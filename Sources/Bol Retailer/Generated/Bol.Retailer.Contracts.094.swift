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
        productListFiltersRequest: Bol.Retailer.ProductListFiltersRequestForm,
        countryCode: String? = nil,
        searchTerm: String? = nil,
        categoryId: String? = nil,
        acceptLanguage: String? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProductListFiltersResponse {
        try await self.contract.retailer.products.listFilters.get(
            BolRetailerContracts.API.Retailer.Products.ListFilters.Request.GetQuery(
                productListFiltersRequest: productListFiltersRequest,
                countryCode: countryCode,
                searchTerm: searchTerm,
                categoryId: categoryId
            ),
            BolRetailerContracts.API.Retailer.Products.ListFilters.Request.GetHeaders(acceptLanguage: acceptLanguage)
        )
    }
}
