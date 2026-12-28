public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct Commission: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var commission: Bol.Retailer.Path.Retailer.Commission { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Commission {
    public func create(commissionQueries: [Bol.Retailer.BulkCommissionQuery]) async throws(Bol.Retailer.Failure) -> Bol.Retailer.BulkCommissionResponse {
        try await self.contract.retailer.commission.create(BolRetailerContracts.API.Retailer.Commission.Request.Create(commissionQueries: commissionQueries))
    }
}
