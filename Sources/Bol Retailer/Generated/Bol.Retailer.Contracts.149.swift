public import Bol_Retailer_Types
public import Byte

extension Bol.Retailer.Path.Retailer.Replenishment {
    public struct LoadCarrierLabels: Sendable {
        package let contract: BolRetailerContracts.API
        package let replenishmentId: String
    }
}

extension Bol.Retailer.Path.Retailer.Replenishment {
    public var loadCarrierLabels: Bol.Retailer.Path.Retailer.Replenishment.LoadCarrierLabels { .init(contract: contract, replenishmentId: replenishmentId) }
}

extension Bol.Retailer.Path.Retailer.Replenishment.LoadCarrierLabels {
    public func get(labelType: String? = nil) async throws(Bol.Retailer.Failure) -> [Byte] {
        try await self.contract.retailer.replenishments.loadCarrierLabels.get(
            replenishmentId: self.replenishmentId,
            BolRetailerContracts.API.Retailer.Replenishments.LoadCarrierLabels.Request.GetQuery(labelType: labelType)
        )
    }
}
