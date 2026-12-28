public import Bol_Retailer_Types
public import Byte

extension Bol.Retailer.Path.Retailer.Replenishment {
    public struct PickList: Sendable {
        package let contract: BolRetailerContracts.API
        package let replenishmentId: String
    }
}

extension Bol.Retailer.Path.Retailer.Replenishment {
    public var pickList: Bol.Retailer.Path.Retailer.Replenishment.PickList { .init(contract: contract, replenishmentId: replenishmentId) }
}

extension Bol.Retailer.Path.Retailer.Replenishment.PickList {
    public func get() async throws(Bol.Retailer.Failure) -> [Byte] { try await self.contract.retailer.replenishments.pickList.get(replenishmentId: self.replenishmentId) }
}
