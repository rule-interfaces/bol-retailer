public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct Shipments: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var shipments: Bol.Retailer.Path.Retailer.Shipments { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Shipments {
    public func get(page: Int32? = nil, fulfilmentMethod: String? = nil, orderId: String? = nil) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ShipmentsResponse {
        try await self.contract.retailer.shipments.get(BolRetailerContracts.API.Retailer.Shipments.Request.GetQuery(page: page, fulfilmentMethod: fulfilmentMethod, orderId: orderId))
    }

    public func create(
        orderItems: [Bol.Retailer.OrderItem],
        shipmentReference: String? = nil,
        shippingLabelId: String? = nil,
        transport: BolRetailerContracts.API.Retailer.Shipments.Request.Create.Transport? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus {
        try await self.contract.retailer.shipments.create(
            BolRetailerContracts.API.Retailer.Shipments.Request.Create(orderItems: orderItems, shipmentReference: shipmentReference, shippingLabelId: shippingLabelId, transport: transport)
        )
    }
}
