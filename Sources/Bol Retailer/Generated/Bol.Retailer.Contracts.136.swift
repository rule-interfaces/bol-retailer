public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Offer {
    public struct Stock: Sendable {
        package let contract: BolRetailerContracts.API
        package let offerId: String
    }
}

extension Bol.Retailer.Path.Retailer.Offer {
    public var stock: Bol.Retailer.Path.Retailer.Offer.Stock { .init(contract: contract, offerId: offerId) }
}

extension Bol.Retailer.Path.Retailer.Offer.Stock {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(
        _ headers: BolRetailerContracts.API.Retailer.Offers.Stock.Request.ReplaceHeaders,
        _ request: BolRetailerContracts.API.Retailer.Offers.Stock.Request.Replace
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus {
        try await self.contract.retailer.offers.stock.replace(offerId: self.offerId, headers, request)
    }
}
