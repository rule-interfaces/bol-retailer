public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct Products: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var products: Bol.Retailer.Path.Retailer.Products { .init(contract: contract) }
}
