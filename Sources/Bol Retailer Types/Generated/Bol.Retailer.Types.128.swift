public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StateTransition: Hashable, Sendable, JSON.Coded {
        public let state: Bol.Retailer.StateTransition.State
        @Named("stateDateTime")
        public var stateDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(stateDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.stateDateTime = stateDateTime
            self.state = .draftAnnouncedInTransitArrivedAtWhInProgressAtWhCancelledDone
        }

        private init(state: Bol.Retailer.StateTransition.State, stateDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.state = state
            self.stateDateTime = stateDateTime
        }
    }
}

extension Bol.Retailer.StateTransition.State {
    public var description: String { rawValue }
}

extension Bol.Retailer.StateTransition {
    public enum State: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case draftAnnouncedInTransitArrivedAtWhInProgressAtWhCancelledDone = "DRAFT, ANNOUNCED, IN_TRANSIT, ARRIVED_AT_WH, IN_PROGRESS_AT_WH, CANCELLED, DONE"
    }
}
