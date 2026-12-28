public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reduction: Hashable, Sendable, JSON.Coded {
        @Named("maximumPrice")
        public var maximumPrice: Double
        @Named("costReduction")
        public var costReduction: Double
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>

        public init(maximumPrice: Double, costReduction: Double, startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) {
            self.maximumPrice = maximumPrice
            self.costReduction = costReduction
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}
