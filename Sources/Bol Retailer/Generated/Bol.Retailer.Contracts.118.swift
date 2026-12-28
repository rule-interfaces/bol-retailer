public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct Content: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var content: Bol.Retailer.Path.Retailer.Content { .init(contract: contract) }
}
