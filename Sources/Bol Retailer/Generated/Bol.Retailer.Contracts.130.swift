public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.DeliveryPromise {
    public struct Profiles: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.DeliveryPromise {
    public var profiles: Bol.Retailer.Path.Retailer.DeliveryPromise.Profiles { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.DeliveryPromise.Profiles {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProfilesResponse { try await self.contract.retailer.deliveryPromise.profiles.get() }
}
