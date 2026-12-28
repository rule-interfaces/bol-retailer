public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct EconomicOperators: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var economicOperators: Bol.Retailer.Path.Retailer.EconomicOperators { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.EconomicOperators {
    public func get(name: String? = nil, page: Int32? = nil, pageSize: Int32? = nil) async throws(Bol.Retailer.Failure) -> Bol.Retailer.EconomicOperatorsPage {
        try await self.contract.retailer.economicOperators.get(BolRetailerContracts.API.Retailer.EconomicOperators.Request.GetQuery(name: name, page: page, pageSize: pageSize))
    }
}
