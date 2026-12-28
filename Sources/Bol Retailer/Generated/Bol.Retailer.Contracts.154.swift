public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct Shipment: Sendable {
        package let contract: BolRetailerContracts.API
        package let shipmentId: String
    }
}

extension Bol.Retailer.Path.Retailer {
    public func shipment(_ shipmentId: String) -> Bol.Retailer.Path.Retailer.Shipment { .init(contract: contract, shipmentId: shipmentId) }
}

extension Bol.Retailer.Path.Retailer.Shipment {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.Shipment { try await self.contract.retailer.shipments.get(shipmentId: self.shipmentId) }
}
