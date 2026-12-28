public import Bol_Retailer_Types
public import Coder
public import GS1_General_Specifications_Standard

extension Bol.Retailer.Path.Retailer.Product {
    public struct ProductIds: Sendable {
        package let contract: BolRetailerContracts.API
        package let ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
    }
}

extension Bol.Retailer.Path.Retailer.Product {
    public var productIds: Bol.Retailer.Path.Retailer.Product.ProductIds { .init(contract: contract, ean: ean) }
}

extension Bol.Retailer.Path.Retailer.Product.ProductIds {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProductIdsResponse { try await self.contract.retailer.products.productIds.get(ean: self.ean) }
}
