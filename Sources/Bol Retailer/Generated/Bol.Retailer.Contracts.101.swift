public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct Retailers: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var retailers: Bol.Retailer.Path.Retailer.Retailers { .init(contract: contract) }
}
