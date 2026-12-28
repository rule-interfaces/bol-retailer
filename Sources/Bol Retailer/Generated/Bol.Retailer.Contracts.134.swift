public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Offer {
    public struct NotForSaleReasons: Sendable {
        package let contract: BolRetailerContracts.API
        package let offerId: String
    }
}

extension Bol.Retailer.Path.Retailer.Offer {
    public var notForSaleReasons: Bol.Retailer.Path.Retailer.Offer.NotForSaleReasons { .init(contract: contract, offerId: offerId) }
}

extension Bol.Retailer.Path.Retailer.Offer.NotForSaleReasons {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.NotForSaleReasons { try await self.contract.retailer.offers.notForSaleReasons.get(offerId: self.offerId) }
}
