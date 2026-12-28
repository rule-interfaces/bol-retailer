public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Subscriptions {
    public struct Subscription: Sendable {
        package let contract: BolRetailerContracts.API
        package let subscriptionId: String
    }
}

extension Bol.Retailer.Path.Retailer.Subscriptions {
    public func subscription(_ subscriptionId: String) -> Bol.Retailer.Path.Retailer.Subscriptions.Subscription { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Bol.Retailer.Path.Retailer.Subscriptions.Subscription {
    public func test() async throws(Bol.Retailer.Failure) -> Bol.Retailer.TestNotificationResponse { try await self.contract.retailer.subscriptions.test.test(subscriptionId: self.subscriptionId) }
}
