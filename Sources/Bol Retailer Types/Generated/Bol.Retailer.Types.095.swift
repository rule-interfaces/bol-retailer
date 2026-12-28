public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferInsight: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var countries: [Bol.Retailer.OfferInsightsCountry]
        public var periods: [Bol.Retailer.Periods]
        public var total: Double?

        public init(name: String, type: String, countries: [Bol.Retailer.OfferInsightsCountry], periods: [Bol.Retailer.Periods], total: Double? = nil) {
            self.name = name
            self.type = type
            self.countries = countries
            self.periods = periods
            self.total = total
        }
    }
}
