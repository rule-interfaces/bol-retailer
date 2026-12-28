public import Bol_Retailer_Types
public import JSON

extension Bol.Retailer.Path.Retailer {
    public struct Subscription: Sendable {
        package let contract: BolRetailerContracts.API
        package let subscriptionId: String
    }
}

extension Bol.Retailer.Path.Retailer {
    public func subscription(_ subscriptionId: String) -> Bol.Retailer.Path.Retailer.Subscription { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Bol.Retailer.Path.Retailer.Subscription {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.SubscriptionResponse { try await self.contract.retailer.subscriptions.get(subscriptionId: self.subscriptionId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(
        resources: [BolRetailerContracts.API.Retailer.Subscriptions.Request.Replace.Resources],
        url: String,
        subscriptionType: BolRetailerContracts.API.Retailer.Subscriptions.Request.Replace.SubscriptionType,
        enabled: Bool? = nil,
        identity: String? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus {
        try await self.contract.retailer.subscriptions.replace(
            subscriptionId: self.subscriptionId,
            BolRetailerContracts.API.Retailer.Subscriptions.Request.Replace(resources: resources, url: url, subscriptionType: subscriptionType, enabled: enabled, identity: identity)
        )
    }

    public func update(
        resources: [BolRetailerContracts.API.Retailer.Subscriptions.Request.Update.Resources]? = nil,
        eventDestination: String? = nil,
        subscriptionType: BolRetailerContracts.API.Retailer.Subscriptions.Request.Update.SubscriptionType? = nil,
        enabled: Bool? = nil,
        identity: String? = nil
    ) async throws(Bol.Retailer.Failure) -> JSON {
        try await self.contract.retailer.subscriptions.update(
            subscriptionId: self.subscriptionId,
            BolRetailerContracts.API.Retailer.Subscriptions.Request.Update(
                resources: resources,
                eventDestination: eventDestination,
                subscriptionType: subscriptionType,
                enabled: enabled,
                identity: identity
            )
        )
    }

    public func delete() async throws(Bol.Retailer.Failure) -> JSON { try await self.contract.retailer.subscriptions.delete(subscriptionId: self.subscriptionId) }
}
