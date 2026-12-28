public import Bol_Retailer_Types
public import Coder
public import GS1_General_Specifications_Standard

extension Bol.Retailer.Path.Retailer {
    public struct Product: Sendable {
        package let contract: BolRetailerContracts.API
        package let ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
    }
}

extension Bol.Retailer.Path.Retailer {
    public func product(_ ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>) -> Bol.Retailer.Path.Retailer.Product { .init(contract: contract, ean: ean) }
}
