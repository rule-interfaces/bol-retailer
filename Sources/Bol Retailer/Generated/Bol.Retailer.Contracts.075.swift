public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Offers {
    public struct Unpublished: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Offers {
    public var unpublished: Bol.Retailer.Path.Retailer.Offers.Unpublished { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Offers.Unpublished {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create() async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus {
        try await self.contract.retailer.offers.unpublished.create(BolRetailerContracts.API.Retailer.Offers.Unpublished.Request.Create())
    }
}
