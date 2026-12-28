public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReducedReplenishment: Hashable, Sendable, JSON.Coded {
        @Named("replenishmentId")
        public var replenishmentId: String
        public var reference: String
        public var lines: [Bol.Retailer.ReducedReplenishmentLines]
        @Named("invalidLines")
        public var invalidLines: [Bol.Retailer.ReducedInvalidReplenishmentLine]
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            replenishmentId: String,
            reference: String,
            lines: [Bol.Retailer.ReducedReplenishmentLines],
            invalidLines: [Bol.Retailer.ReducedInvalidReplenishmentLine],
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.replenishmentId = replenishmentId
            self.reference = reference
            self.lines = lines
            self.invalidLines = invalidLines
            self.creationDateTime = creationDateTime
        }
    }
}
