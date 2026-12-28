public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct Insights: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var insights: Bol.Retailer.Path.Retailer.Insights { .init(contract: contract) }
}
