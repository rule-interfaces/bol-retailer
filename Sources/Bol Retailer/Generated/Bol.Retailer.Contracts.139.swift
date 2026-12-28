public import Bol_Retailer_Types
public import IETF_RFC_4648

extension Bol.Retailer.Path.Retailer.Invoice {
    public struct Specification: Sendable {
        package let contract: BolRetailerContracts.API
        package let invoiceId: String
    }
}

extension Bol.Retailer.Path.Retailer.Invoice {
    public var specification: Bol.Retailer.Path.Retailer.Invoice.Specification { .init(contract: contract, invoiceId: invoiceId) }
}

extension Bol.Retailer.Path.Retailer.Invoice.Specification {
    public func get(page: Int32? = nil) async throws(Bol.Retailer.Failure) -> IETF.RFC.`4648`.Base64.Bytes {
        try await self.contract.retailer.invoices.specification.get(invoiceId: self.invoiceId, BolRetailerContracts.API.Retailer.Invoices.Specification.Request.GetQuery(page: page))
    }
}
