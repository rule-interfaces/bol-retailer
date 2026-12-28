public import Coder
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateReplenishmentLine: Hashable, Sendable, JSON.Coded {
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
        public var quantity: Int32

        public init(ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>, quantity: Int32) {
            self.ean = ean
            self.quantity = quantity
        }
    }
}
