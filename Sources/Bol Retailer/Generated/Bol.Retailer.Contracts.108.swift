public import Bol_Retailer_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Bol.Retailer.Path.Retailer.Shipments {
    public struct Shipment: Sendable {
        package let contract: BolRetailerContracts.API
        package let shipmentId: String
    }
}

extension Bol.Retailer.Path.Retailer.Shipments {
    public func shipment(_ shipmentId: String) -> Bol.Retailer.Path.Retailer.Shipments.Shipment { .init(contract: contract, shipmentId: shipmentId) }
}

extension Bol.Retailer.Path.Retailer.Shipments.Shipment {
    public func upload(invoice: HTTP.Body.Multipart.File) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus {
        try await self.contract.retailer.shipments.invoices.upload(shipmentId: self.shipmentId, BolRetailerContracts.API.Retailer.Shipments.Invoices.Request.Upload(invoice: invoice))
    }
}
