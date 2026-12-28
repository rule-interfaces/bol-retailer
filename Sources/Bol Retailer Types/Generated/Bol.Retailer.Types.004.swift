public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferListResponse: Hashable, Sendable, JSON.Coded {
        public var offers: [Bol.Retailer.OfferResponse]
        public var page: Bol.Retailer.Page

        public init(offers: [Bol.Retailer.OfferResponse], page: Bol.Retailer.Page) {
            self.offers = offers
            self.page = page
        }
    }
}
