public import Coder
import Coder_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommissionRate: Hashable, Sendable, JSON.Coded {
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
        @Named("dateRanges")
        public var dateRanges: [Bol.Retailer.CommissionDateRange]

        public init(ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>, dateRanges: [Bol.Retailer.CommissionDateRange]) {
            self.ean = ean
            self.dateRanges = dateRanges
        }
    }
}
