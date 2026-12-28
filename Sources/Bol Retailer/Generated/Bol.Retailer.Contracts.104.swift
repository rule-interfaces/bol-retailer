public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct Returns: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var returns: Bol.Retailer.Path.Retailer.Returns { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Returns {
    public func get(
        page: Int32? = nil,
        handled: Bool? = nil,
        fulfilmentMethod: BolRetailerContracts.API.Retailer.Returns.Request.GetQuery.FulfilmentMethod? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ReturnsResponse {
        try await self.contract.retailer.returns.get(BolRetailerContracts.API.Retailer.Returns.Request.GetQuery(page: page, handled: handled, fulfilmentMethod: fulfilmentMethod))
    }

    public func create(
        orderItemId: String,
        quantityReturned: Int32,
        handlingResult: BolRetailerContracts.API.Retailer.Returns.Request.Create.HandlingResult
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus {
        try await self.contract.retailer.returns.create(
            BolRetailerContracts.API.Retailer.Returns.Request.Create(orderItemId: orderItemId, quantityReturned: quantityReturned, handlingResult: handlingResult)
        )
    }
}
