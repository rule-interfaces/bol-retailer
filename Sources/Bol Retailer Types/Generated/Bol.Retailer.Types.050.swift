public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaRetailerRating: Hashable, Sendable, JSON.Coded {
        @Named("retailerId")
        public var retailerId: String
        public var rating: Int32
        @Named("ratingCounts")
        public var ratingCounts: Bol.Retailer.RetailerRatingCounts
        @Named("calculationDateTime")
        public var calculationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(retailerId: String, rating: Int32, ratingCounts: Bol.Retailer.RetailerRatingCounts, calculationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.retailerId = retailerId
            self.rating = rating
            self.ratingCounts = ratingCounts
            self.calculationDateTime = calculationDateTime
        }
    }
}
