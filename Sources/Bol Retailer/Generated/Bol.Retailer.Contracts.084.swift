public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Insights {
    public struct ProductRanks: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Insights {
    public var productRanks: Bol.Retailer.Path.Retailer.Insights.ProductRanks { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Insights.ProductRanks {
    public func get(
        _ query: BolRetailerContracts.API.Retailer.Insights.ProductRanks.Request.GetQuery,
        _ headers: BolRetailerContracts.API.Retailer.Insights.ProductRanks.Request.GetHeaders
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProductRanks {
        try await self.contract.retailer.insights.productRanks.get(query, headers)
    }
}
