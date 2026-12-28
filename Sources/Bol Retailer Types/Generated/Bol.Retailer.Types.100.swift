import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SalesForecastPeriod: Hashable, Sendable, JSON.Coded {
        @Named("weeksAhead")
        public var weeksAhead: Int32
        public var total: Bol.Retailer.Total
        public var countries: [Bol.Retailer.Countries]

        public init(weeksAhead: Int32, total: Bol.Retailer.Total, countries: [Bol.Retailer.Countries]) {
            self.weeksAhead = weeksAhead
            self.total = total
            self.countries = countries
        }
    }
}
