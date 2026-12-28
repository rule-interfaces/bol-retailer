public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Orders {
    public struct Cancellation: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Orders {
    public var cancellation: Bol.Retailer.Path.Retailer.Orders.Cancellation { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Orders.Cancellation {
    public func cancel(orderItems: [Bol.Retailer.OrderItemCancellation]) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus {
        try await self.contract.retailer.orders.cancellation.cancel(BolRetailerContracts.API.Retailer.Orders.Cancellation.Request.Cancel(orderItems: orderItems))
    }
}
