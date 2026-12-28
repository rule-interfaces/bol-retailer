public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Replenishments {
    public struct DeliveryDates: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Replenishments {
    public var deliveryDates: Bol.Retailer.Path.Retailer.Replenishments.DeliveryDates { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Replenishments.DeliveryDates {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.DeliveryDatesResponse { try await self.contract.retailer.replenishments.deliveryDates.get() }
}
