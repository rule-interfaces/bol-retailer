public import Bol_Retailer_Types
public import Coder
public import GS1_General_Specifications_Standard

extension Bol.Retailer.Path.Retailer.Product {
    public struct Ratings: Sendable {
        package let contract: BolRetailerContracts.API
        package let ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
    }
}

extension Bol.Retailer.Path.Retailer.Product {
    public var ratings: Bol.Retailer.Path.Retailer.Product.Ratings { .init(contract: contract, ean: ean) }
}

extension Bol.Retailer.Path.Retailer.Product.Ratings {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProductRatingsResponse { try await self.contract.retailer.products.ratings.get(ean: self.ean) }
}
