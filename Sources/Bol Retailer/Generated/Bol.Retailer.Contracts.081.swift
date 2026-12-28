public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Insights {
    public struct Offer: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Insights {
    public var offer: Bol.Retailer.Path.Retailer.Insights.Offer { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Insights.Offer {
    public func get(
        offerId: String,
        period: BolRetailerContracts.API.Retailer.Insights.Offer.Request.GetQuery.Period,
        numberOfPeriods: Int32,
        name: BolRetailerContracts.API.Retailer.Insights.Offer.Request.GetQuery.Name
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.OfferInsights {
        try await self.contract.retailer.insights.offer.get(
            BolRetailerContracts.API.Retailer.Insights.Offer.Request.GetQuery(offerId: offerId, period: period, numberOfPeriods: numberOfPeriods, name: name)
        )
    }
}
