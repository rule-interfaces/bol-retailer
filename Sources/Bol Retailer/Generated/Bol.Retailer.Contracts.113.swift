public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Subscriptions {
    public struct Test: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Subscriptions {
    public var test: Bol.Retailer.Path.Retailer.Subscriptions.Test { .init(contract: contract) }
}
