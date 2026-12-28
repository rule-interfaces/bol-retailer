public import Bol_Retailer_Types
public import JSON

extension Bol.Retailer.Path.Retailer {
    public struct Subscriptions: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var subscriptions: Bol.Retailer.Path.Retailer.Subscriptions { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Subscriptions {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.SubscriptionsResponse { try await self.contract.retailer.subscriptions.get() }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        resources: [BolRetailerContracts.API.Retailer.Subscriptions.Request.Create.Resources],
        eventDestination: String,
        subscriptionType: BolRetailerContracts.API.Retailer.Subscriptions.Request.Create.SubscriptionType,
        enabled: Bool? = nil,
        identity: String? = nil
    ) async throws(Bol.Retailer.Failure) -> JSON {
        try await self.contract.retailer.subscriptions.create(
            BolRetailerContracts.API.Retailer.Subscriptions.Request.Create(
                resources: resources,
                eventDestination: eventDestination,
                subscriptionType: subscriptionType,
                enabled: enabled,
                identity: identity
            )
        )
    }
}
