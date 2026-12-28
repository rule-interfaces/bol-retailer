public import Bol_Retailer_Types
public import Coder
public import GS1_General_Specifications_Standard

extension Bol.Retailer.Path.Retailer {
    public struct CommissionStep: Sendable {
        package let contract: BolRetailerContracts.API
        package let ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
    }
}

extension Bol.Retailer.Path.Retailer {
    public func commission(_ ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>) -> Bol.Retailer.Path.Retailer.CommissionStep { .init(contract: contract, ean: ean) }
}

extension Bol.Retailer.Path.Retailer.CommissionStep {
    public func get(unitPrice: Double, condition: BolRetailerContracts.API.Retailer.Commission.Request.GetQuery.Condition? = nil) async throws(Bol.Retailer.Failure) -> Bol.Retailer.Commission {
        try await self.contract.retailer.commission.get(ean: self.ean, BolRetailerContracts.API.Retailer.Commission.Request.GetQuery(unitPrice: unitPrice, condition: condition))
    }
}
