public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompetingOffersResponse: Hashable, Sendable, JSON.Coded {
        public var offers: [Bol.Retailer.Offer]

        public init(offers: [Bol.Retailer.Offer]) {
            self.offers = offers
        }
    }
}
