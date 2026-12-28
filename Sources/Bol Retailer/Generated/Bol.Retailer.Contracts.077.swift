public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Offers {
    public struct UnpublishedStep: Sendable {
        package let contract: BolRetailerContracts.API
        package let reportId: String
    }
}

extension Bol.Retailer.Path.Retailer.Offers {
    public func unpublished(_ reportId: String) -> Bol.Retailer.Path.Retailer.Offers.UnpublishedStep { .init(contract: contract, reportId: reportId) }
}

extension Bol.Retailer.Path.Retailer.Offers.UnpublishedStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Bol.Retailer.Failure) { try await self.contract.retailer.offers.unpublished.get(reportId: self.reportId) }
}
