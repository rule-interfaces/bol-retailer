public import Coder
import Coder_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Inventory: Hashable, Sendable, JSON.Coded {
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
        public var bsku: String
        @Named("gradedStock")
        public var gradedStock: Int32
        @Named("regularStock")
        public var regularStock: Int32
        public var title: String

        public init(ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>, bsku: String, gradedStock: Int32, regularStock: Int32, title: String) {
            self.ean = ean
            self.bsku = bsku
            self.gradedStock = gradedStock
            self.regularStock = regularStock
            self.title = title
        }
    }
}
