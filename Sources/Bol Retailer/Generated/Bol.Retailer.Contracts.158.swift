public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct Promotion: Sendable {
        package let contract: BolRetailerContracts.API
        package let promotionId: String
    }
}

extension Bol.Retailer.Path.Retailer {
    public func promotion(_ promotionId: String) -> Bol.Retailer.Path.Retailer.Promotion { .init(contract: contract, promotionId: promotionId) }
}

extension Bol.Retailer.Path.Retailer.Promotion {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.Promotion { try await self.contract.retailer.promotions.get(promotionId: self.promotionId) }
}
