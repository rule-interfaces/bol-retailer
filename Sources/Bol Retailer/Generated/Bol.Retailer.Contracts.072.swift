public import Bol_Retailer_Types

extension Bol.Retailer.Path {
    public struct Retailer: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path {
    public var retailer: Bol.Retailer.Path.Retailer { .init(contract: contract) }
}
