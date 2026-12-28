public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct Promotions: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var promotions: Bol.Retailer.Path.Retailer.Promotions { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Promotions {
    public func get(promotionType: BolRetailerContracts.API.Retailer.Promotions.Request.GetQuery.PromotionType, page: Int32? = nil) async throws(Bol.Retailer.Failure) -> Bol.Retailer.Promotions {
        try await self.contract.retailer.promotions.get(BolRetailerContracts.API.Retailer.Promotions.Request.GetQuery(promotionType: promotionType, page: page))
    }
}
