public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct Rma: Sendable {
        package let contract: BolRetailerContracts.API
        package let returnId: String
    }
}

extension Bol.Retailer.Path.Retailer {
    public func rma(_ returnId: String) -> Bol.Retailer.Path.Retailer.Rma { .init(contract: contract, returnId: returnId) }
}

extension Bol.Retailer.Path.Retailer.Rma {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.Return { try await self.contract.retailer.returns.get(returnId: self.returnId) }

    public func handle(
        handlingResult: BolRetailerContracts.API.Retailer.Returns.Request.Handle.HandlingResult? = nil,
        quantityReturned: Int32? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus {
        try await self.contract.retailer.returns.handle(
            returnId: self.returnId,
            BolRetailerContracts.API.Retailer.Returns.Request.Handle(handlingResult: handlingResult, quantityReturned: quantityReturned)
        )
    }
}
