public import Bol_Retailer_Types
public import Coder
public import GS1_General_Specifications_Standard

extension Bol.Retailer.Path.Retailer.Product {
    public struct Assets: Sendable {
        package let contract: BolRetailerContracts.API
        package let ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
    }
}

extension Bol.Retailer.Path.Retailer.Product {
    public var assets: Bol.Retailer.Path.Retailer.Product.Assets { .init(contract: contract, ean: ean) }
}

extension Bol.Retailer.Path.Retailer.Product.Assets {
    public func get(usage: String? = nil) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProductAssetsResponse {
        try await self.contract.retailer.products.assets.get(ean: self.ean, BolRetailerContracts.API.Retailer.Products.Assets.Request.GetQuery(usage: usage))
    }
}
