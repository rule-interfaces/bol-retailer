public import Bol_Retailer_Types
public import Coder
public import GS1_General_Specifications_Standard

extension Bol.Retailer.Path.Retailer.Product {
    public struct Offers: Sendable {
        package let contract: BolRetailerContracts.API
        package let ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
    }
}

extension Bol.Retailer.Path.Retailer.Product {
    public var offers: Bol.Retailer.Path.Retailer.Product.Offers { .init(contract: contract, ean: ean) }
}

extension Bol.Retailer.Path.Retailer.Product.Offers {
    public func get(
        page: Int32? = nil,
        countryCode: BolRetailerContracts.API.Retailer.Products.Offers.Request.GetQuery.CountryCode? = nil,
        bestOfferOnly: Bool? = nil,
        condition: BolRetailerContracts.API.Retailer.Products.Offers.Request.GetQuery.Condition? = nil,
        includeRefurbishedConditions: Bool? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.CompetingOffersResponse {
        try await self.contract.retailer.products.offers.get(
            ean: self.ean,
            BolRetailerContracts.API.Retailer.Products.Offers.Request.GetQuery(
                page: page,
                countryCode: countryCode,
                bestOfferOnly: bestOfferOnly,
                condition: condition,
                includeRefurbishedConditions: includeRefurbishedConditions
            )
        )
    }
}
