public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct DeliveryPromise: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var deliveryPromise: Bol.Retailer.Path.Retailer.DeliveryPromise { .init(contract: contract) }
}
