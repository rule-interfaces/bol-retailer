import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePickupTimeSlot: Hashable, Sendable, JSON.Coded {
        @Named("fromDateTime")
        public var fromDateTime: String
        @Named("untilDateTime")
        public var untilDateTime: String

        public init(fromDateTime: String, untilDateTime: String) {
            self.fromDateTime = fromDateTime
            self.untilDateTime = untilDateTime
        }
    }
}
