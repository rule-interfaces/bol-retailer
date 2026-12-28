public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct Order: Sendable {
        package let contract: BolRetailerContracts.API
        package let orderId: String
    }
}

extension Bol.Retailer.Path.Retailer {
    public func order(_ orderId: String) -> Bol.Retailer.Path.Retailer.Order { .init(contract: contract, orderId: orderId) }
}

extension Bol.Retailer.Path.Retailer.Order {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.Order { try await self.contract.retailer.orders.get(orderId: self.orderId) }
}
