public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Insights.Performance {
    public struct Indicator: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Insights.Performance {
    public var indicator: Bol.Retailer.Path.Retailer.Insights.Performance.Indicator { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Insights.Performance.Indicator {
    public func get(
        name: BolRetailerContracts.API.Retailer.Insights.Performance.Indicator.Request.GetQuery.Name,
        year: String,
        week: String
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.PerformanceIndicators {
        try await self.contract.retailer.insights.performance.indicator.get(BolRetailerContracts.API.Retailer.Insights.Performance.Indicator.Request.GetQuery(name: name, year: year, week: week))
    }
}
