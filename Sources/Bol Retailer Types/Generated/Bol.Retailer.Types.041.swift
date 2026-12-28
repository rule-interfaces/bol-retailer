import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PickupTimeSlotsResponse: Hashable, Sendable, JSON.Coded {
        @Named("timeSlots")
        public var timeSlots: [Bol.Retailer.PickupTimeSlot]?

        public init(timeSlots: [Bol.Retailer.PickupTimeSlot]? = nil) {
            self.timeSlots = timeSlots
        }
    }
}
