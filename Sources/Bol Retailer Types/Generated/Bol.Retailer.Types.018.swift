import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferInsights: Hashable, Sendable, JSON.Coded {
        @Named("offerInsights")
        public var offerInsights: [Bol.Retailer.OfferInsight]

        public init(offerInsights: [Bol.Retailer.OfferInsight]) {
            self.offerInsights = offerInsights
        }
    }
}
