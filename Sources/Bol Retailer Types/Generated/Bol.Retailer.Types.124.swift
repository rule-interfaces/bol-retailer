public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplenishmentPickupTimeSlot: Hashable, Sendable, JSON.Coded {
        @Named("fromDateTime")
        public var fromDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("untilDateTime")
        public var untilDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(fromDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, untilDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.fromDateTime = fromDateTime
            self.untilDateTime = untilDateTime
        }
    }
}
