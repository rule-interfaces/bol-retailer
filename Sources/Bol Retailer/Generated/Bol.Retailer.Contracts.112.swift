public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Subscriptions {
    public struct SignatureKeys: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Subscriptions {
    public var signatureKeys: Bol.Retailer.Path.Retailer.Subscriptions.SignatureKeys { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Subscriptions.SignatureKeys {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.SignatureKeys { try await self.contract.retailer.subscriptions.signatureKeys.get() }
}
