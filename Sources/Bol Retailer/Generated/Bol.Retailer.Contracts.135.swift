public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Offer {
    public struct Price: Sendable {
        package let contract: BolRetailerContracts.API
        package let offerId: String
    }
}

extension Bol.Retailer.Path.Retailer.Offer {
    public var price: Bol.Retailer.Path.Retailer.Offer.Price { .init(contract: contract, offerId: offerId) }
}

extension Bol.Retailer.Path.Retailer.Offer.Price {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(pricing: BolRetailerContracts.API.Retailer.Offers.Price.Request.Replace.Pricing? = nil) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus {
        try await self.contract.retailer.offers.price.replace(offerId: self.offerId, BolRetailerContracts.API.Retailer.Offers.Price.Request.Replace(pricing: pricing))
    }
}
