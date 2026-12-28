import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryDatesResponse: Hashable, Sendable, JSON.Coded {
        @Named("deliveryDates")
        public var deliveryDates: [String]

        public init(deliveryDates: [String]) {
            self.deliveryDates = deliveryDates
        }
    }
}
