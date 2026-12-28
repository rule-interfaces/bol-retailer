public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct Transports: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var transports: Bol.Retailer.Path.Retailer.Transports { .init(contract: contract) }
}
