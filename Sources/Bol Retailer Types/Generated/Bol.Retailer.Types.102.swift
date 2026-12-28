public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TotalPeriod: Hashable, Sendable, JSON.Coded {
        public var period: Bol.Retailer.SearchTermsPeriod
        public var total: Int32
        public var countries: [Bol.Retailer.SearchTermsCountry]

        public init(period: Bol.Retailer.SearchTermsPeriod, total: Int32, countries: [Bol.Retailer.SearchTermsCountry]) {
            self.period = period
            self.total = total
            self.countries = countries
        }
    }
}
