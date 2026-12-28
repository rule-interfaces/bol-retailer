public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTermsPeriod: Hashable, Sendable, JSON.Coded {
        public var day: String?
        public var week: String?
        public var month: String?
        public var year: String?

        public init(day: String? = nil, week: String? = nil, month: String? = nil, year: String? = nil) {
            self.day = day
            self.week = week
            self.month = month
            self.year = year
        }
    }
}
