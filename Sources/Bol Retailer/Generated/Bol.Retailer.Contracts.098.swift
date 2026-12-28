public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Replenishments {
    public struct ProductDestinations: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Replenishments {
    public var productDestinations: Bol.Retailer.Path.Retailer.Replenishments.ProductDestinations { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Replenishments.ProductDestinations {
    public func create(eans: [Bol.Retailer.Ean]) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus {
        try await self.contract.retailer.replenishments.productDestinations.create(BolRetailerContracts.API.Retailer.Replenishments.ProductDestinations.Request.Create(eans: eans))
    }
}
