import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryOptionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("deliveryOptions")
        public var deliveryOptions: [Bol.Retailer.DeliveryOption]

        public init(deliveryOptions: [Bol.Retailer.DeliveryOption]) {
            self.deliveryOptions = deliveryOptions
        }
    }
}
