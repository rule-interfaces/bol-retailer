public import Bol_Retailer_Types
public import Coder
public import GS1_General_Specifications_Standard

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
        ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>,
        date: String,
        type: BolRetailerContracts.API.Retailer.Insights.ProductRanks.Request.GetQuery.TypeValue? = nil,
        page: Int32? = nil,
        acceptLanguage: BolRetailerContracts.API.Retailer.Insights.ProductRanks.Request.GetHeaders.Values.AcceptLanguage? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProductRanks {
        try await self.contract.retailer.insights.productRanks.get(
            BolRetailerContracts.API.Retailer.Insights.ProductRanks.Request.GetQuery(ean: ean, date: date, type: type, page: page),
            BolRetailerContracts.API.Retailer.Insights.ProductRanks.Request.GetHeaders(acceptLanguage: acceptLanguage)
        )
    }
}
