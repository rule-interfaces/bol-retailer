public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Shipments.Invoices {
    public struct Requests: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Shipments.Invoices {
    public var requests: Bol.Retailer.Path.Retailer.Shipments.Invoices.Requests { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Shipments.Invoices.Requests {
    public func get(shipmentId: String? = nil, page: Int32? = nil, state: String? = nil) async throws(Bol.Retailer.Failure) -> Bol.Retailer.InvoiceRequestsResponse {
        try await self.contract.retailer.shipments.invoices.requests.get(
            BolRetailerContracts.API.Retailer.Shipments.Invoices.Requests.Request.GetQuery(shipmentId: shipmentId, page: page, state: state)
        )
    }
}
