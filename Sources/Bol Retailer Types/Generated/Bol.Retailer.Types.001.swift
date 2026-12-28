public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotForSaleReasons: Hashable, Sendable, JSON.Coded {
        @Named("offerId")
        public var offerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var countries: [Bol.Retailer.NotForSaleReasonsCountry]?

        public init(offerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, countries: [Bol.Retailer.NotForSaleReasonsCountry]? = nil) {
            self.offerId = offerId
            self.countries = countries
        }
    }
}
