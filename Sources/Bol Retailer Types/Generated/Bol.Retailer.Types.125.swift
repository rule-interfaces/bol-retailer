public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadCarrier: Hashable, Sendable, JSON.Coded {
        public var sscc: String?
        @Named("transportLabelTrackAndTrace")
        public var transportLabelTrackAndTrace: String?
        @Named("transportState")
        public var transportState: String?
        @Named("transportStateUpdateDateTime")
        public var transportStateUpdateDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(sscc: String? = nil, transportLabelTrackAndTrace: String? = nil, transportState: String? = nil, transportStateUpdateDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.sscc = sscc
            self.transportLabelTrackAndTrace = transportLabelTrackAndTrace
            self.transportState = transportState
            self.transportStateUpdateDateTime = transportStateUpdateDateTime
        }
    }
}
