public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Content {
    public struct UploadReport: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Content {
    public var uploadReport: Bol.Retailer.Path.Retailer.Content.UploadReport { .init(contract: contract) }
}
