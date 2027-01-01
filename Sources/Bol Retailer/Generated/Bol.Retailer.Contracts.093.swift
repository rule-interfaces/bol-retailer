public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Products {
    public struct List: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Products {
    public var list: Bol.Retailer.Path.Retailer.Products.List { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Products.List {
    public func create(
        countryCode: BolRetailerContracts.API.Retailer.Products.List.Request.Create.CountryCode? = nil,
        searchTerm: String? = nil,
        categoryId: String? = nil,
        filterRanges: [Bol.Retailer.ProductListFilterRange]? = nil,
        filterValues: [Bol.Retailer.ProductListFilterValue]? = nil,
        sort: BolRetailerContracts.API.Retailer.Products.List.Request.Create.Sort? = nil,
        page: Int32? = nil,
        acceptLanguage: String? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProductListResponse {
        try await self.contract.retailer.products.list.create(
            BolRetailerContracts.API.Retailer.Products.List.Request.CreateHeaders(acceptLanguage: acceptLanguage),
            BolRetailerContracts.API.Retailer.Products.List.Request.Create(
                countryCode: countryCode,
                searchTerm: searchTerm,
                categoryId: categoryId,
                filterRanges: filterRanges,
                filterValues: filterValues,
                sort: sort,
                page: page
            )
        )
    }
}
