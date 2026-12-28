public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SalesForecastResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var total: Bol.Retailer.Total
        public var countries: [Bol.Retailer.Countries]
        public var periods: [Bol.Retailer.SalesForecastPeriod]

        public init(name: String, type: String, total: Bol.Retailer.Total, countries: [Bol.Retailer.Countries], periods: [Bol.Retailer.SalesForecastPeriod]) {
            self.name = name
            self.type = type
            self.total = total
            self.countries = countries
            self.periods = periods
        }
    }
}
