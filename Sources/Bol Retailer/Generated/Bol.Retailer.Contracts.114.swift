public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Subscriptions {
    public struct WithRemovalToken: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Subscriptions {
    public var withRemovalToken: Bol.Retailer.Path.Retailer.Subscriptions.WithRemovalToken { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Subscriptions.WithRemovalToken {
    public func create(
        resources: [BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken.Request.Create.Resources],
        eventDestination: String,
        subscriptionType: BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken.Request.Create.SubscriptionType,
        enabled: Bool? = nil,
        identity: String? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.SubscriptionCreateResponse {
        try await self.contract.retailer.subscriptions.withRemovalToken.create(
            BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken.Request.Create(
                resources: resources,
                eventDestination: eventDestination,
                subscriptionType: subscriptionType,
                enabled: enabled,
                identity: identity
            )
        )
    }
}
