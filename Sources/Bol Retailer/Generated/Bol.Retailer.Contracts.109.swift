public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct ShippingLabels: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var shippingLabels: Bol.Retailer.Path.Retailer.ShippingLabels { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.ShippingLabels {
    public func create(orderItems: [Bol.Retailer.DeliveryOptionsRequestOrderItem], shippingLabelOfferId: String) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus {
        try await self.contract.retailer.shippingLabels.create(BolRetailerContracts.API.Retailer.ShippingLabels.Request.Create(orderItems: orderItems, shippingLabelOfferId: shippingLabelOfferId))
    }
}
