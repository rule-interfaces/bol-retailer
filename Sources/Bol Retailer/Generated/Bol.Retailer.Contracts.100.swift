public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Replenishments {
    public struct Destinations: Sendable {
        package let contract: BolRetailerContracts.API
        package let productDestinationsId: String
    }
}

extension Bol.Retailer.Path.Retailer.Replenishments {
    public func destinations(_ productDestinationsId: String) -> Bol.Retailer.Path.Retailer.Replenishments.Destinations { .init(contract: contract, productDestinationsId: productDestinationsId) }
}

extension Bol.Retailer.Path.Retailer.Replenishments.Destinations {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProductDestinationsResponse {
        try await self.contract.retailer.replenishments.productDestinations.get(productDestinationsId: self.productDestinationsId)
    }
}
