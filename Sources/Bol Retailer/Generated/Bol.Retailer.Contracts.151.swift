public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct Retailer: Sendable {
        package let contract: BolRetailerContracts.API
        package let retailerId: String
    }
}

extension Bol.Retailer.Path.Retailer {
    public func retailer(_ retailerId: String) -> Bol.Retailer.Path.Retailer.Retailer { .init(contract: contract, retailerId: retailerId) }
}

extension Bol.Retailer.Path.Retailer.Retailer {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.RetailerInformationResponse { try await self.contract.retailer.retailers.get(retailerId: self.retailerId) }
}
