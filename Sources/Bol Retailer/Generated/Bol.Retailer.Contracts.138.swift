public import Bol_Retailer_Types
public import IETF_RFC_4648

extension Bol.Retailer.Path.Retailer {
    public struct Invoice: Sendable {
        package let contract: BolRetailerContracts.API
        package let invoiceId: String
    }
}

extension Bol.Retailer.Path.Retailer {
    public func invoice(_ invoiceId: String) -> Bol.Retailer.Path.Retailer.Invoice { .init(contract: contract, invoiceId: invoiceId) }
}

extension Bol.Retailer.Path.Retailer.Invoice {
    public func get() async throws(Bol.Retailer.Failure) -> IETF.RFC.`4648`.Base64.Bytes { try await self.contract.retailer.invoices.get(invoiceId: self.invoiceId) }
}
