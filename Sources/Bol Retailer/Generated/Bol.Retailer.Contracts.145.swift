public import Bol_Retailer_Types
public import Coder
public import GS1_General_Specifications_Standard

extension Bol.Retailer.Path.Retailer.Product {
    public struct PriceStarBoundaries: Sendable {
        package let contract: BolRetailerContracts.API
        package let ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
    }
}

extension Bol.Retailer.Path.Retailer.Product {
    public var priceStarBoundaries: Bol.Retailer.Path.Retailer.Product.PriceStarBoundaries { .init(contract: contract, ean: ean) }
}

extension Bol.Retailer.Path.Retailer.Product.PriceStarBoundaries {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.PriceStarBoundaries { try await self.contract.retailer.products.priceStarBoundaries.get(ean: self.ean) }
}
