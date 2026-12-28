public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.ShippingLabels {
    public struct DeliveryOptions: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.ShippingLabels {
    public var deliveryOptions: Bol.Retailer.Path.Retailer.ShippingLabels.DeliveryOptions { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.ShippingLabels.DeliveryOptions {
    public func create(orderItems: [Bol.Retailer.DeliveryOptionsRequestOrderItem]) async throws(Bol.Retailer.Failure) -> Bol.Retailer.DeliveryOptionsResponse {
        try await self.contract.retailer.shippingLabels.deliveryOptions.create(BolRetailerContracts.API.Retailer.ShippingLabels.DeliveryOptions.Request.Create(orderItems: orderItems))
    }
}
