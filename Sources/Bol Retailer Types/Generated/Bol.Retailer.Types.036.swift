public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriceStarBoundaries: Hashable, Sendable, JSON.Coded {
        @Named("lastModifiedDateTime")
        public var lastModifiedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("priceStarBoundaryLevels")
        public var priceStarBoundaryLevels: [Bol.Retailer.PriceStarBoundaryLevels]

        public init(lastModifiedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, priceStarBoundaryLevels: [Bol.Retailer.PriceStarBoundaryLevels]) {
            self.lastModifiedDateTime = lastModifiedDateTime
            self.priceStarBoundaryLevels = priceStarBoundaryLevels
        }
    }
}
