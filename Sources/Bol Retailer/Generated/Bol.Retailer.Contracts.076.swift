public import Bol_Retailer_Types
public import Byte

extension Bol.Retailer.Path.Retailer.Offers {
    public struct ExportStep: Sendable {
        package let contract: BolRetailerContracts.API
        package let reportId: String
    }
}

extension Bol.Retailer.Path.Retailer.Offers {
    public func export(_ reportId: String) -> Bol.Retailer.Path.Retailer.Offers.ExportStep { .init(contract: contract, reportId: reportId) }
}

extension Bol.Retailer.Path.Retailer.Offers.ExportStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Bol.Retailer.Failure) -> [Byte] { try await self.contract.retailer.offers.export.get(reportId: self.reportId) }
}
