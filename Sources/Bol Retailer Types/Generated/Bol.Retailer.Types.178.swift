public import Coder
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReducedReplenishmentLines: Hashable, Sendable, JSON.Coded {
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>

        public init(ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>) {
            self.ean = ean
        }
    }
}
