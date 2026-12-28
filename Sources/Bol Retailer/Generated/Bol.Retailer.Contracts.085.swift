public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Insights {
    public struct SalesForecast: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Insights {
    public var salesForecast: Bol.Retailer.Path.Retailer.Insights.SalesForecast { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Insights.SalesForecast {
    public func get(offerId: String, weeksAhead: Int32) async throws(Bol.Retailer.Failure) -> Bol.Retailer.SalesForecastResponse {
        try await self.contract.retailer.insights.salesForecast.get(BolRetailerContracts.API.Retailer.Insights.SalesForecast.Request.GetQuery(offerId: offerId, weeksAhead: weeksAhead))
    }
}
