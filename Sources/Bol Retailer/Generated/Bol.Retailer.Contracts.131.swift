public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct WhiteSpots: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var whiteSpots: Bol.Retailer.Path.Retailer.WhiteSpots { .init(contract: contract) }
}
