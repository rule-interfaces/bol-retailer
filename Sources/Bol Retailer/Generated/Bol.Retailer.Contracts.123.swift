public import Bol_Retailer_Types
public import Coder
public import GS1_General_Specifications_Standard

extension Bol.Retailer.Path.Retailer.Content {
    public struct CatalogProductsStep: Sendable {
        package let contract: BolRetailerContracts.API
        package let ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
    }
}

extension Bol.Retailer.Path.Retailer.Content {
    public func catalogProducts(_ ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>) -> Bol.Retailer.Path.Retailer.Content.CatalogProductsStep { .init(contract: contract, ean: ean) }
}

extension Bol.Retailer.Path.Retailer.Content.CatalogProductsStep {
    public func get(
        acceptLanguage: BolRetailerContracts.API.Retailer.Content.CatalogProducts.Request.GetHeaders.Values.AcceptLanguage? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.CatalogProduct {
        try await self.contract.retailer.content.catalogProducts.get(ean: self.ean, BolRetailerContracts.API.Retailer.Content.CatalogProducts.Request.GetHeaders(acceptLanguage: acceptLanguage))
    }
}
