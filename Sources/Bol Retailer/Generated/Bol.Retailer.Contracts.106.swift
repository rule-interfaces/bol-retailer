public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Shipments {
    public struct Invoices: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Shipments {
    public var invoices: Bol.Retailer.Path.Retailer.Shipments.Invoices { .init(contract: contract) }
}
