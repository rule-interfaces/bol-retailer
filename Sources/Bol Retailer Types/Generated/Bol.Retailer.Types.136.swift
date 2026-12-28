public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReducedReturn: Hashable, Sendable, JSON.Coded {
        @Named("returnId")
        public var returnId: String
        @Named("registrationDateTime")
        public var registrationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("fulfilmentMethod")
        public var fulfilmentMethod: String
        @Named("returnItems")
        public var returnItems: [Bol.Retailer.ReducedReturnItem]

        public init(returnId: String, registrationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, fulfilmentMethod: String, returnItems: [Bol.Retailer.ReducedReturnItem]) {
            self.returnId = returnId
            self.registrationDateTime = registrationDateTime
            self.fulfilmentMethod = fulfilmentMethod
            self.returnItems = returnItems
        }
    }
}
