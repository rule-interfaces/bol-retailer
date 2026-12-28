public import Bol_Retailer_Types

extension Bol.Retailer.Path {
    public struct Shared: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path {
    public var shared: Bol.Retailer.Path.Shared { .init(contract: contract) }
}
