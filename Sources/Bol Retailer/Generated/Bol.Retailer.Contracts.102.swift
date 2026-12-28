public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Retailers {
    public struct PerformanceStatus: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Retailers {
    public var performanceStatus: Bol.Retailer.Path.Retailer.Retailers.PerformanceStatus { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Retailers.PerformanceStatus {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.PerformanceStatus { try await self.contract.retailer.retailers.performanceStatus.get() }
}
