public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Offer: Hashable, Sendable, JSON.Coded {
        @Named("offerId")
        public var offerId: String
        @Named("retailerId")
        public var retailerId: String
        @Named("countryCode")
        public var countryCode: String
        @Named("bestOffer")
        public var bestOffer: Bool
        public var price: Double
        @Named("fulfilmentMethod")
        public var fulfilmentMethod: String
        public var condition: String?
        @Named("ultimateOrderTime")
        public var ultimateOrderTime: String?
        @Named("minDeliveryDate")
        public var minDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("maxDeliveryDate")
        public var maxDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            offerId: String,
            retailerId: String,
            countryCode: String,
            bestOffer: Bool,
            price: Double,
            fulfilmentMethod: String,
            condition: String? = nil,
            ultimateOrderTime: String? = nil,
            minDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            maxDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.offerId = offerId
            self.retailerId = retailerId
            self.countryCode = countryCode
            self.bestOffer = bestOffer
            self.price = price
            self.fulfilmentMethod = fulfilmentMethod
            self.condition = condition
            self.ultimateOrderTime = ultimateOrderTime
            self.minDeliveryDate = minDeliveryDate
            self.maxDeliveryDate = maxDeliveryDate
        }
    }
}
