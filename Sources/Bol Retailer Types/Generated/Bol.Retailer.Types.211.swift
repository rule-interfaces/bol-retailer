public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerformanceIndicatorPeriod: Hashable, Sendable, JSON.Coded {
        public var week: String
        public var year: String

        public init(week: String, year: String) {
            self.week = week
            self.year = year
        }
    }
}
