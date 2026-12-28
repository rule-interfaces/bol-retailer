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
        _ headers: BolRetailerContracts.API.Retailer.Products.List.Request.CreateHeaders,
        _ request: BolRetailerContracts.API.Retailer.Products.List.Request.Create
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProductListResponse {
        try await self.contract.retailer.products.list.create(headers, request)
    }
}
