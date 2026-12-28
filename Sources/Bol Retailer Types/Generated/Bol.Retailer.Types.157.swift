public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReducedPromotion: Hashable, Sendable, JSON.Coded {
        @Named("promotionId")
        public var promotionId: String
        public var title: String
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var countries: [Bol.Retailer.PromotionCountryCode]
        @Named("promotionType")
        public var promotionType: Bol.Retailer.ReducedPromotion.PromotionType
        @Named("retailerSpecificPromotion")
        public var retailerSpecificPromotion: Bool
        public var campaign: Bol.Retailer.Campaign?

        public init(
            promotionId: String,
            title: String,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            countries: [Bol.Retailer.PromotionCountryCode],
            promotionType: Bol.Retailer.ReducedPromotion.PromotionType,
            retailerSpecificPromotion: Bool,
            campaign: Bol.Retailer.Campaign? = nil
        ) {
            self.promotionId = promotionId
            self.title = title
            self.startDateTime = startDateTime
            self.endDateTime = endDateTime
            self.countries = countries
            self.promotionType = promotionType
            self.retailerSpecificPromotion = retailerSpecificPromotion
            self.campaign = campaign
        }
    }
}

extension Bol.Retailer.ReducedPromotion.PromotionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWARENESS": .awareness
            case "PRICE_OFF": .priceOff
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awareness: "AWARENESS"
        case .priceOff: "PRICE_OFF"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.ReducedPromotion {
    public enum PromotionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awareness
        case priceOff
        case other(String)
    }
}
