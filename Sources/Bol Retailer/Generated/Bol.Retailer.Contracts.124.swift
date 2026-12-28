public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Content {
    public struct UploadReportStep: Sendable {
        package let contract: BolRetailerContracts.API
        package let uploadId: String
    }
}

extension Bol.Retailer.Path.Retailer.Content {
    public func uploadReport(_ uploadId: String) -> Bol.Retailer.Path.Retailer.Content.UploadReportStep { .init(contract: contract, uploadId: uploadId) }
}

extension Bol.Retailer.Path.Retailer.Content.UploadReportStep {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.UploadReportResponse { try await self.contract.retailer.content.uploadReport.get(uploadId: self.uploadId) }
}
