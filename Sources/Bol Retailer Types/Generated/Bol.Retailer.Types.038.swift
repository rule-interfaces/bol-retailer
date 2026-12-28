public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductRatingsResponse: Hashable, Sendable, JSON.Coded {
        public var ratings: [Bol.Retailer.ProductRatingsRating]

        public init(ratings: [Bol.Retailer.ProductRatingsRating]) {
            self.ratings = ratings
        }
    }
}
