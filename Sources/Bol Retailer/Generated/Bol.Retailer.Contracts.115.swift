public import Bol_Retailer_Types
public import JSON

extension Bol.Retailer.Path.Retailer.Subscriptions {
    public struct Cleanup: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Subscriptions {
    public var cleanup: Bol.Retailer.Path.Retailer.Subscriptions.Cleanup { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Subscriptions.Cleanup {
    public func create(removalTokens: [String]) async throws(Bol.Retailer.Failure) -> JSON {
        try await self.contract.retailer.subscriptions.cleanup.create(BolRetailerContracts.API.Retailer.Subscriptions.Cleanup.Request.Create(removalTokens: removalTokens))
    }
}
