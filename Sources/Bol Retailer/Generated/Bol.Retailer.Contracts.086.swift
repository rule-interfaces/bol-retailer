public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Insights {
    public struct SearchTerms: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Insights {
    public var searchTerms: Bol.Retailer.Path.Retailer.Insights.SearchTerms { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Insights.SearchTerms {
    public func get(
        searchTerm: String,
        period: BolRetailerContracts.API.Retailer.Insights.SearchTerms.Request.GetQuery.Period,
        numberOfPeriods: Int32,
        relatedSearchTerms: Bool? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.SearchTerms {
        try await self.contract.retailer.insights.searchTerms.get(
            BolRetailerContracts.API.Retailer.Insights.SearchTerms.Request.GetQuery(searchTerm: searchTerm, period: period, numberOfPeriods: numberOfPeriods, relatedSearchTerms: relatedSearchTerms)
        )
    }
}
