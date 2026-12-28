public import Bol_Retailer_Types
public import IETF_RFC_4648

extension Bol.Retailer.Path.Retailer {
    public struct Invoices: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var invoices: Bol.Retailer.Path.Retailer.Invoices { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Invoices {
    public func get(periodStartDate: String? = nil, periodEndDate: String? = nil) async throws(Bol.Retailer.Failure) -> IETF.RFC.`4648`.Base64.Bytes {
        try await self.contract.retailer.invoices.get(BolRetailerContracts.API.Retailer.Invoices.Request.GetQuery(periodStartDate: periodStartDate, periodEndDate: periodEndDate))
    }
}
