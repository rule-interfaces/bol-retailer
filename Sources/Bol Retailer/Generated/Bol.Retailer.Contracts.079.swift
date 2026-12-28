public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct Commissions: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var commissions: Bol.Retailer.Path.Retailer.Commissions { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Commissions {
    public func create(products: [Bol.Retailer.Ean]) async throws(Bol.Retailer.Failure) -> Bol.Retailer.BulkCommissionRatesMultiStatusResponse {
        try await self.contract.retailer.commissions.create(BolRetailerContracts.API.Retailer.Commissions.Request.Create(products: products))
    }
}
