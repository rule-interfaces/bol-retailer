public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Insights {
    public struct Performance: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Insights {
    public var performance: Bol.Retailer.Path.Retailer.Insights.Performance { .init(contract: contract) }
}
