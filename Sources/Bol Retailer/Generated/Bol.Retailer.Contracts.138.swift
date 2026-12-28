public import Bol_Retailer_Types
public import Byte
public import JSON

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
    public func get() async throws(Bol.Retailer.Failure) -> JSON { try await self.contract.retailer.invoices.get(invoiceId: self.invoiceId) }

    public func pdf() async throws(Bol.Retailer.Failure) -> [Byte] { try await self.contract.retailer.invoices.pdf(invoiceId: self.invoiceId) }
}
