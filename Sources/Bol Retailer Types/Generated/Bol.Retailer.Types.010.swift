public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetailerOffer: Hashable, Sendable, JSON.Coded {
        @Named("offerId")
        public var offerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(offerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.offerId = offerId
        }
    }
}
