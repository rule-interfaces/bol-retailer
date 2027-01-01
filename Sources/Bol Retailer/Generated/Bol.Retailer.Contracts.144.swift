public import Bol_Retailer_Types
public import Coder
public import GS1_General_Specifications_Standard

extension Bol.Retailer.Path.Retailer.Product {
    public struct Placement: Sendable {
        package let contract: BolRetailerContracts.API
        package let ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
    }
}

extension Bol.Retailer.Path.Retailer.Product {
    public var placement: Bol.Retailer.Path.Retailer.Product.Placement { .init(contract: contract, ean: ean) }
}

extension Bol.Retailer.Path.Retailer.Product.Placement {
    public func get(
        countryCode: BolRetailerContracts.API.Retailer.Products.Placement.Request.GetQuery.CountryCode? = nil,
        acceptLanguage: BolRetailerContracts.API.Retailer.Products.Placement.Request.GetHeaders.Values.AcceptLanguage? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProductPlacementResponse {
        try await self.contract.retailer.products.placement.get(
            ean: self.ean,
            BolRetailerContracts.API.Retailer.Products.Placement.Request.GetQuery(countryCode: countryCode),
            BolRetailerContracts.API.Retailer.Products.Placement.Request.GetHeaders(acceptLanguage: acceptLanguage)
        )
    }
}
