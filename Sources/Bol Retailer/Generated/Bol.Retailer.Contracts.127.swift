public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.EconomicOperator {
    public struct Item: Sendable {
        package let contract: BolRetailerContracts.API
        package let id: String
    }
}

extension Bol.Retailer.Path.Retailer.EconomicOperator {
    public func callAsFunction(_ id: String) -> Bol.Retailer.Path.Retailer.EconomicOperator.Item { .init(contract: contract, id: id) }
}

extension Bol.Retailer.Path.Retailer.EconomicOperator.Item {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.EconomicOperator { try await self.contract.retailer.economicOperator.get(id: self.id) }

    public func replace(
        name: String,
        address: Bol.Retailer.OperatorAddress,
        contactInformation: Bol.Retailer.OperatorContact,
        externalReference: String? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.EconomicOperator {
        try await self.contract.retailer.economicOperator.replace(
            id: self.id,
            BolRetailerContracts.API.Retailer.EconomicOperator.Request.Replace(name: name, address: address, contactInformation: contactInformation, externalReference: externalReference)
        )
    }

    public func delete() async throws(Bol.Retailer.Failure) -> Bol.Retailer.EconomicOperator { try await self.contract.retailer.economicOperator.delete(id: self.id) }
}
