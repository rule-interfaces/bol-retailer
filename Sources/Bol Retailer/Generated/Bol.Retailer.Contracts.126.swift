public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct EconomicOperator: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var economicOperator: Bol.Retailer.Path.Retailer.EconomicOperator { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.EconomicOperator {
    public func create(
        name: String,
        address: Bol.Retailer.OperatorAddress,
        contactInformation: Bol.Retailer.OperatorContact,
        externalReference: String? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.EconomicOperator {
        try await self.contract.retailer.economicOperator.create(
            BolRetailerContracts.API.Retailer.EconomicOperator.Request.Create(name: name, address: address, contactInformation: contactInformation, externalReference: externalReference)
        )
    }
}
