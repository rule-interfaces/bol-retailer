public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Offers {
    public struct Export: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Offers {
    public var export: Bol.Retailer.Path.Retailer.Offers.Export { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Offers.Export {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create() async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus {
        try await self.contract.retailer.offers.export.create(BolRetailerContracts.API.Retailer.Offers.Export.Request.Create())
    }
}
