public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Retailer {
    public struct Ratings: Sendable {
        package let contract: BolRetailerContracts.API
        package let retailerId: String
    }
}

extension Bol.Retailer.Path.Retailer.Retailer {
    public var ratings: Bol.Retailer.Path.Retailer.Retailer.Ratings { .init(contract: contract, retailerId: retailerId) }
}

extension Bol.Retailer.Path.Retailer.Retailer.Ratings {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.BetaRetailerRating { try await self.contract.retailer.retailers.ratings.get(retailerId: self.retailerId) }
}
