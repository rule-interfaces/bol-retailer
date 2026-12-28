public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsResponse: Hashable, Sendable, JSON.Coded {
        public var subscriptions: [Bol.Retailer.SubscriptionResponse]

        public init(subscriptions: [Bol.Retailer.SubscriptionResponse]) {
            self.subscriptions = subscriptions
        }
    }
}
