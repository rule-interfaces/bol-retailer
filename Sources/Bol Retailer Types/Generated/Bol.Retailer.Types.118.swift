public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductRatingsRating: Hashable, Sendable, JSON.Coded {
        public var rating: Int32
        public var count: Int32?

        public init(rating: Int32, count: Int32? = nil) {
            self.rating = rating
            self.count = count
        }
    }
}
