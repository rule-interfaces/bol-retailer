public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Promotion {
    public struct Products: Sendable {
        package let contract: BolRetailerContracts.API
        package let promotionId: String
    }
}

extension Bol.Retailer.Path.Retailer.Promotion {
    public var products: Bol.Retailer.Path.Retailer.Promotion.Products { .init(contract: contract, promotionId: promotionId) }
}

extension Bol.Retailer.Path.Retailer.Promotion.Products {
    public func get(page: Int32? = nil) async throws(Bol.Retailer.Failure) -> Bol.Retailer.Products {
        try await self.contract.retailer.promotions.products.get(promotionId: self.promotionId, BolRetailerContracts.API.Retailer.Promotions.Products.Request.GetQuery(page: page))
    }
}
