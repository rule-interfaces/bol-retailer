public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Retailers {
    public struct KpiScores: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Retailers {
    public var kpiScores: Bol.Retailer.Path.Retailer.Retailers.KpiScores { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Retailers.KpiScores {
    public func get(kpi: BolRetailerContracts.API.Retailer.Retailers.KpiScores.Request.GetQuery.Kpi, week: String) async throws(Bol.Retailer.Failure) -> Bol.Retailer.KpiScore {
        try await self.contract.retailer.retailers.kpiScores.get(BolRetailerContracts.API.Retailer.Retailers.KpiScores.Request.GetQuery(kpi: kpi, week: week))
    }
}
