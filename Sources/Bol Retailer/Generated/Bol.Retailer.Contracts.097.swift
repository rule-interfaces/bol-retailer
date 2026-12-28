public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Replenishments {
    public struct PickupTimeSlots: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Replenishments {
    public var pickupTimeSlots: Bol.Retailer.Path.Retailer.Replenishments.PickupTimeSlots { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Replenishments.PickupTimeSlots {
    public func create(address: Bol.Retailer.PickupTimeSlotsAddress, numberOfLoadCarriers: Int32) async throws(Bol.Retailer.Failure) -> Bol.Retailer.PickupTimeSlotsResponse {
        try await self.contract.retailer.replenishments.pickupTimeSlots.create(
            BolRetailerContracts.API.Retailer.Replenishments.PickupTimeSlots.Request.Create(address: address, numberOfLoadCarriers: numberOfLoadCarriers)
        )
    }
}
