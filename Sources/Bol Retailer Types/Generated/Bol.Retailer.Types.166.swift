public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Periods: Hashable, Sendable, JSON.Coded {
        public var period: Bol.Retailer.OfferInsightsPeriod
        public var total: Double?
        public var countries: [Bol.Retailer.OfferInsightsCountry]?

        public init(period: Bol.Retailer.OfferInsightsPeriod, total: Double? = nil, countries: [Bol.Retailer.OfferInsightsCountry]? = nil) {
            self.period = period
            self.total = total
            self.countries = countries
        }
    }
}
