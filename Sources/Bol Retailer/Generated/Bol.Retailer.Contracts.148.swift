public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct Replenishment: Sendable {
        package let contract: BolRetailerContracts.API
        package let replenishmentId: String
    }
}

extension Bol.Retailer.Path.Retailer {
    public func replenishment(_ replenishmentId: String) -> Bol.Retailer.Path.Retailer.Replenishment { .init(contract: contract, replenishmentId: replenishmentId) }
}

extension Bol.Retailer.Path.Retailer.Replenishment {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.ReplenishmentResponse { try await self.contract.retailer.replenishments.get(replenishmentId: self.replenishmentId) }

    public func replace(
        state: String? = nil,
        deliveryInfo: BolRetailerContracts.API.Retailer.Replenishments.Request.Replace.DeliveryInfo? = nil,
        numberOfLoadCarriers: Int32? = nil,
        loadCarriers: [Bol.Retailer.UpdateLoadCarrier]? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus {
        try await self.contract.retailer.replenishments.replace(
            replenishmentId: self.replenishmentId,
            BolRetailerContracts.API.Retailer.Replenishments.Request.Replace(state: state, deliveryInfo: deliveryInfo, numberOfLoadCarriers: numberOfLoadCarriers, loadCarriers: loadCarriers)
        )
    }
}
